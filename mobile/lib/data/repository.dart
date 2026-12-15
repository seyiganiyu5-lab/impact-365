import 'dart:typed_data';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/locale_controller.dart';
import 'models.dart';

/// All reads/writes to Supabase go through here so screens stay simple.
/// Security is enforced in the database with Row Level Security.
class Repo {
  Repo._();

  static SupabaseClient get _db => Supabase.instance.client;
  static String get _uid => _db.auth.currentUser!.id;
  static String get _lang => LocaleController.instance.languageCode;

  /// "Today" for devotions and challenges: the church's day (Abidjan = UTC),
  /// the same day the database uses, not the phone's (Lagos is an hour ahead).
  static DateTime get _churchToday => DateTime.now().toUtc();

  static String _dateOnly(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  // ---------------------------------------------------------------- Profile

  static Future<Profile> myProfile() async {
    final row = await _db
        .from('profiles')
        .select()
        .eq('id', _uid)
        .maybeSingle();
    if (row != null) return Profile.fromJson(row);

    // No profile yet (account created before the database was set up):
    // create it from the sign-up details.
    final meta = _db.auth.currentUser?.userMetadata ?? const {};
    final created = await _db
        .from('profiles')
        .insert({
          'id': _uid,
          'full_name':
              meta['full_name'] ??
              _db.auth.currentUser?.email?.split('@').first,
          'preferred_language': _lang,
        })
        .select()
        .single();
    return Profile.fromJson(created);
  }

  static Future<void> updateProfile({String? fullName, String? phone}) => _db
      .from('profiles')
      .update({'full_name': ?fullName, 'phone': ?phone})
      .eq('id', _uid);

  static Future<void> savePreferredLanguage(String code) =>
      _db.from('profiles').update({'preferred_language': code}).eq('id', _uid);

  static Future<void> setNotify(NotifyTopic topic, bool on) =>
      _db.from('profiles').update({topic.column: on}).eq('id', _uid);

  /// Deletes the signed-in member's account and all their data.
  static Future<void> deleteMyAccount() async {
    // Photos live in Storage, outside the database: remove them first.
    try {
      await _removeAvatarFiles();
    } catch (_) {
      // Not a reason to keep the account.
    }
    await _db.rpc('delete_my_account');
  }

  // ---------------------------------------------------------- Profile photo

  static const avatarMaxBytes = 2 * 1024 * 1024;

  /// File names in my avatars folder.
  static Future<List<String>> _avatarFiles() async {
    final files = await _db.storage.from('avatars').list(path: _uid);
    return [
      for (final f in files)
        if (f.name.isNotEmpty && !f.name.startsWith('.')) '$_uid/${f.name}',
    ];
  }

  static Future<void> _removeAvatarFiles({String? keepUrl}) async {
    final files = await _avatarFiles();
    final remove = [
      for (final f in files)
        if (keepUrl == null || !keepUrl.endsWith('/$f')) f,
    ];
    if (remove.isNotEmpty) await _db.storage.from('avatars').remove(remove);
  }

  /// Uploads a new profile photo and uses it. Returns its URL.
  static Future<String> uploadAvatar(
    Uint8List bytes, {
    required String contentType,
  }) async {
    final ext = switch (contentType) {
      'image/png' => 'png',
      'image/webp' => 'webp',
      _ => 'jpg',
    };
    final current = (await myProfile()).avatarUrl;
    // Room for the new file: keep only the photo in use (max 3 allowed).
    await _removeAvatarFiles(keepUrl: current);

    final path = '$_uid/${DateTime.now().millisecondsSinceEpoch}.$ext';
    final bucket = _db.storage.from('avatars');
    await bucket.uploadBinary(
      path,
      bytes,
      fileOptions: FileOptions(contentType: contentType, upsert: false),
    );
    final url = bucket.getPublicUrl(path);
    await _db.from('profiles').update({'avatar_url': url}).eq('id', _uid);

    // The old photo is no longer used.
    try {
      await _removeAvatarFiles(keepUrl: url);
    } catch (_) {
      // Cleaned up on the next upload.
    }
    return url;
  }

  /// Back to initials.
  static Future<void> removeAvatar() async {
    await _db.from('profiles').update({'avatar_url': null}).eq('id', _uid);
    try {
      await _removeAvatarFiles();
    } catch (_) {
      // Cleaned up on the next upload.
    }
  }

  static Future<UserStats> myStats() async {
    final res = await _db.rpc('my_stats');
    return UserStats.fromJson(Map<String, dynamic>.from(res as Map));
  }

  // -------------------------------------------------------------- Devotions

  static const _devotionSelect =
      'id, devotion_date, day_number, slot, image_url, '
      'devotion_translations(lang, theme, verse_reference, verse_text, god_says, i_understand, i_do, audio_url)';

  /// The member's journey day: 1 on the day they signed up. Devotions are
  /// stored by this day number, so each member follows their own path.
  static Future<int> _journeyDay() async =>
      (await _db.rpc('my_journey_day')) as int? ?? 1;

  /// Gives a journey devotion the calendar date it falls on for this member.
  static Map<String, dynamic> _dated(Map<String, dynamic> row, int day) {
    final n = row['day_number'] as int?;
    if (n == null) return row;
    return {
      ...row,
      'devotion_date': _dateOnly(
        _churchToday.subtract(Duration(days: day - n)),
      ),
    };
  }

  static Future<List<Devotion>> _build(
    List<Map<String, dynamic>> rows,
    int day,
  ) async {
    final done = await _myCompletedDevotionIds(
      rows.map((r) => r['id'] as String).toList(),
    );
    return rows
        .map((r) => Devotion.fromRow(_dated(r, day), _lang, completedIds: done))
        .whereType<Devotion>()
        .toList();
  }

  static Future<Set<String>> _myCompletedDevotionIds(List<String> ids) async {
    if (ids.isEmpty) return {};
    final rows = await _db
        .from('devotion_completions')
        .select('devotion_id')
        .eq('user_id', _uid)
        .inFilter('devotion_id', ids);
    return rows.map((r) => r['devotion_id'] as String).toSet();
  }

  /// Published devotions of the member's last [days] journey days, newest first.
  static Future<List<Devotion>> recentDevotions({int days = 14}) async {
    final day = await _journeyDay();
    final rows = await _db
        .from('devotions')
        .select(_devotionSelect)
        .gte('day_number', day - days)
        .lte('day_number', day)
        .order('day_number', ascending: false);
    return _build(rows, day);
  }

  /// Which of [ids] the member saved with the bookmark button.
  static Future<Set<String>> bookmarkedDevotionIds(List<String> ids) async {
    if (ids.isEmpty) return {};
    final rows = await _db
        .from('devotion_bookmarks')
        .select('devotion_id')
        .eq('user_id', _uid)
        .inFilter('devotion_id', ids);
    return rows.map((r) => r['devotion_id'] as String).toSet();
  }

  static Future<void> setDevotionBookmark(String id, bool saved) => saved
      ? _db.from('devotion_bookmarks').upsert({
          'user_id': _uid,
          'devotion_id': id,
        })
      : _db
            .from('devotion_bookmarks')
            .delete()
            .eq('user_id', _uid)
            .eq('devotion_id', id);

  static Future<List<Devotion>> todayDevotions() async {
    final day = await _journeyDay();
    final rows = await _db
        .from('devotions')
        .select(_devotionSelect)
        .eq('day_number', day);
    return (await _build(rows, day))
      ..sort((a, b) => a.slot.index.compareTo(b.slot.index));
  }

  static Future<Devotion?> devotion(String id) async {
    final row = await _db
        .from('devotions')
        .select(_devotionSelect)
        .eq('id', id)
        .maybeSingle();
    if (row == null) return null;
    return (await _build([row], await _journeyDay())).firstOrNull;
  }

  static Future<void> completeDevotion(String id) => _db
      .from('devotion_completions')
      .upsert({'user_id': _uid, 'devotion_id': id});

  // ------------------------------------------------------------- Challenges

  static Future<Challenge?> todayChallenge() async {
    final row = await _db
        .from('challenges')
        .select(
          'id, challenge_date, image_url, '
          'challenge_translations(lang, title, description, verse_reference, verse_text)',
        )
        .eq('challenge_date', _dateOnly(_churchToday))
        .maybeSingle();
    if (row == null) return null;
    final done = await _db
        .from('challenge_completions')
        .select('challenge_id')
        .eq('user_id', _uid)
        .eq('challenge_id', row['id'] as String)
        .maybeSingle();
    return Challenge.fromRow(row, _lang, completed: done != null);
  }

  static Future<void> completeChallenge(String id, {String? note}) =>
      _db.from('challenge_completions').upsert({
        'user_id': _uid,
        'challenge_id': id,
        if (note != null && note.trim().isNotEmpty) 'note': note.trim(),
      });

  // ---------------------------------------------------------------- Journal

  static Future<JournalEntry> journalFor(DateTime day) async {
    final row = await _db
        .from('journal_entries')
        .select()
        .eq('user_id', _uid)
        .eq('entry_date', _dateOnly(day))
        .maybeSingle();
    return row == null ? JournalEntry() : JournalEntry.fromJson(row);
  }

  /// My journal pages, newest first.
  static Future<List<JournalEntry>> journalEntries({int limit = 120}) async {
    final rows = await _db
        .from('journal_entries')
        .select()
        .eq('user_id', _uid)
        .order('entry_date', ascending: false)
        .limit(limit);
    return rows.map(JournalEntry.fromJson).where((e) => !e.isEmpty).toList();
  }

  static Future<void> saveJournal(DateTime day, JournalEntry e) =>
      _db.from('journal_entries').upsert({
        'user_id': _uid,
        'entry_date': _dateOnly(day),
        'god_shows': e.godShows,
        'must_change': e.mustChange,
        'pray_for': e.prayFor,
        'gratitude': e.gratitude,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }, onConflict: 'user_id,entry_date');

  // ---------------------------------------------------------------- Prayers

  static Future<List<PrayerRequest>> myPrayers({required bool answered}) async {
    final rows = await _db
        .from('prayer_requests')
        .select()
        .eq('user_id', _uid)
        .eq('is_answered', answered)
        .order(answered ? 'answered_at' : 'created_at', ascending: false);
    return rows.map(PrayerRequest.fromJson).toList();
  }

  static Future<void> addPrayer({
    required String title,
    String? details,
    bool shared = false,
    bool anonymous = false,
  }) => _db.from('prayer_requests').insert({
    'user_id': _uid,
    'title': title,
    'details': details,
    'is_shared': shared,
    'is_anonymous': anonymous,
  });

  static Future<void> markPrayerAnswered(String id, {String? testimony}) => _db
      .from('prayer_requests')
      .update({
        'is_answered': true,
        'answered_at': DateTime.now().toUtc().toIso8601String(),
        'testimony': testimony,
      })
      .eq('id', id);

  static Future<void> deletePrayer(String id) =>
      _db.from('prayer_requests').delete().eq('id', id);

  static Future<List<CommunityPrayer>> communityPrayers({
    int limit = 100,
  }) async {
    final rows = await _db
        .from('community_prayers')
        .select()
        .eq('is_answered', false)
        .order('created_at', ascending: false)
        .limit(limit);
    return rows.map(CommunityPrayer.fromJson).toList();
  }

  static Future<void> setIPrayed(String prayerId, bool prayed) => prayed
      ? _db.from('prayer_intercessions').upsert({
          'prayer_id': prayerId,
          'user_id': _uid,
        })
      : _db
            .from('prayer_intercessions')
            .delete()
            .eq('prayer_id', prayerId)
            .eq('user_id', _uid);

  // --------------------------------------------------------------- Holy SOS

  static Future<void> submitHelpRequest({
    required HelpCategory category,
    required String description,
    required bool anonymous,
    required bool leadersOnly,
  }) => _db.from('help_requests').insert({
    'user_id': _uid,
    'category': category.dbValue,
    'description': description,
    'is_anonymous': anonymous,
    'leaders_only': leadersOnly,
  });

  static Future<List<HelpNeed>> communityNeeds() async {
    final rows = await _db
        .from('community_needs')
        .select()
        .eq('is_mine', false)
        .order('created_at', ascending: false)
        .limit(100);
    return rows.map(HelpNeed.fromJson).toList();
  }

  /// The member closes their own request ("Mon besoin est comblé").
  static Future<void> resolveMyHelpRequest(String id) => _db
      .from('help_requests')
      .update({'status': 'resolved'})
      .eq('id', id)
      .eq('user_id', _uid);

  static Future<void> offerHelp(String requestId, String message) => _db
      .from('help_offers')
      .insert({'request_id': requestId, 'helper_id': _uid, 'message': message});

  static Future<List<MyHelpRequest>> myHelpRequests() async {
    final (rows, offerRows) = await (
      _db
          .from('help_requests')
          .select('id, category, description, status, staff_note, created_at')
          .eq('user_id', _uid)
          .order('created_at', ascending: false),
      // Offers with the helper's name (members can't read other profiles).
      _db.from('my_help_offers').select().order('created_at'),
    ).wait;
    final offersByRequest = <String, List<HelpOffer>>{};
    for (final o in offerRows) {
      offersByRequest
          .putIfAbsent(o['request_id'] as String, () => [])
          .add(
            HelpOffer(
              id: o['id'] as String,
              message: o['message'] as String,
              helperName: o['helper_name'] as String?,
              createdAt: DateTime.parse(o['created_at'] as String),
            ),
          );
    }
    return rows
        .map(
          (r) => MyHelpRequest(
            id: r['id'] as String,
            category: HelpCategory.fromDb(r['category'] as String),
            description: r['description'] as String,
            status: r['status'] as String,
            staffNote: r['staff_note'] as String?,
            createdAt: DateTime.parse(r['created_at'] as String),
            offers: offersByRequest[r['id']] ?? const [],
          ),
        )
        .toList();
  }

  // ------------------------------------------- Conversations with leaders

  static Future<List<Conversation>> myConversations() async {
    final rows = await _db
        .from('conversations')
        .select(
          'id, subject, status, last_message_at, '
          'messages(body, created_at, is_from_staff, read_at)',
        )
        .eq('user_id', _uid)
        .order('last_message_at', ascending: false);
    return rows.map((r) {
      final msgs = (r['messages'] as List).cast<Map<String, dynamic>>()
        ..sort(
          (a, b) =>
              (a['created_at'] as String).compareTo(b['created_at'] as String),
        );
      return Conversation(
        id: r['id'] as String,
        subject: r['subject'] as String,
        status: r['status'] as String,
        lastMessageAt: DateTime.parse(r['last_message_at'] as String),
        lastMessage: msgs.isEmpty ? null : msgs.last['body'] as String,
        lastFromStaff: msgs.isNotEmpty && msgs.last['is_from_staff'] == true,
        unread: msgs
            .where((m) => m['is_from_staff'] == true && m['read_at'] == null)
            .length,
      );
    }).toList();
  }

  static Future<Conversation> conversation(String id) async {
    final r = await _db
        .from('conversations')
        .select('id, subject, status, last_message_at')
        .eq('id', id)
        .single();
    return Conversation(
      id: r['id'] as String,
      subject: r['subject'] as String,
      status: r['status'] as String,
      lastMessageAt: DateTime.parse(r['last_message_at'] as String),
    );
  }

  /// Creates the conversation and its first message; returns the new id.
  static Future<String> startConversation(String subject, String body) async {
    final row = await _db
        .from('conversations')
        .insert({'user_id': _uid, 'subject': subject})
        .select('id')
        .single();
    final id = row['id'] as String;
    await sendMessage(id, body);
    return id;
  }

  static Future<void> sendMessage(String conversationId, String body) =>
      _db.from('messages').insert({
        'conversation_id': conversationId,
        'sender_id': _uid,
        'body': body,
      });

  /// Live stream of the messages in a conversation (Supabase Realtime).
  static Stream<List<ChatMessage>> messagesStream(String conversationId) => _db
      .from('messages')
      .stream(primaryKey: ['id'])
      .eq('conversation_id', conversationId)
      .order('created_at')
      .map((rows) => rows.map(ChatMessage.fromJson).toList());

  static Future<void> markStaffMessagesRead(String conversationId) => _db
      .from('messages')
      .update({'read_at': DateTime.now().toUtc().toIso8601String()})
      .eq('conversation_id', conversationId)
      .eq('is_from_staff', true)
      .isFilter('read_at', null);

  static String get currentUserId => _uid;

  // ---------------------------------------------------------- Announcements

  static Future<List<Announcement>> announcements() async {
    final rows = await _db
        .from('announcements')
        .select()
        .or('lang.is.null,lang.eq.$_lang')
        .order('created_at', ascending: false)
        .limit(50);
    return rows.map(Announcement.fromJson).toList();
  }
}
