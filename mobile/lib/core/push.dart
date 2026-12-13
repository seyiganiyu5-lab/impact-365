import 'dart:async';
import 'dart:ui' show Color;

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'env.dart';
import 'locale_controller.dart';

/// Phone alerts (push notifications) through Firebase Cloud Messaging.
///
/// The phone's Firebase token is saved in Supabase (push_devices) while a
/// member is signed in; the server decides who gets which alert. Tapping an
/// alert opens the matching page (chat, devotion, Holy SOS...).
///
/// Android only for now: iPhone alerts need an Apple Developer account.
class Push {
  Push._();

  // Uses the classic FCM registration token (getToken / onTokenRefresh),
  // which the `push` server function sends to. firebase_messaging 17 marks
  // it deprecated in favour of a newer "installation ID" flow; it still
  // works, and switching would need the server changed at the same time.

  /// Shows alerts that arrive while the app is open (Android only shows
  /// Firebase alerts by itself when the app is in the background).
  static final _local = FlutterLocalNotificationsPlugin();

  /// Unread leader replies + announcements not opened yet: the number on
  /// the bell on the home page.
  static final unread = ValueNotifier<int>(0);

  /// The part of [unread] that is new announcements (the bell opens the
  /// Notifications tab when that is all there is).
  static int newAnnouncements = 0;
  static const _seenKey = 'announcements_seen_at';

  static bool _ready = false;
  static String? _token;

  /// A page to open once the app has started (alert tapped while closed).
  static String? _pending;

  /// Opens an app page; set by the router.
  static void Function(String route)? openRoute;

  static const _askedKey = 'push_permission_asked';

  /// True when Firebase is set up in env.json and started on this phone.
  static bool get available => _ready;

  /// Why alerts are off on this phone (shown on the Notifications page to
  /// help with setup). Never contains the values themselves.
  static String? problem;

  static Future<void> init() async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      problem = 'Android only for now';
      return;
    }
    if (!Env.pushConfigured) {
      final missing = [
        if (Env.firebaseApiKey.isEmpty) 'FIREBASE_API_KEY',
        if (Env.firebaseAppId.isEmpty) 'FIREBASE_APP_ID',
        if (Env.firebaseSenderId.isEmpty) 'FIREBASE_SENDER_ID',
        if (Env.firebaseProjectId.isEmpty) 'FIREBASE_PROJECT_ID',
      ];
      problem = 'env.json: missing ${missing.join(', ')}';
      return;
    }
    try {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: Env.firebaseApiKey,
          appId: Env.firebaseAppId,
          messagingSenderId: Env.firebaseSenderId,
          projectId: Env.firebaseProjectId,
        ),
      );
      _ready = true;
    } catch (e) {
      debugPrint('Push disabled, Firebase did not start: $e');
      problem = 'Firebase did not start: $e';
      return;
    }

    final m = FirebaseMessaging.instance;
    // ignore: deprecated_member_use
    m.onTokenRefresh.listen((t) {
      _token = t;
      unawaited(_register());
    });
    await _local.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
      ),
      onDidReceiveNotificationResponse: (r) => _openLink(r.payload),
    );
    FirebaseMessaging.onMessage.listen((msg) {
      unawaited(_showNow(msg));
      unawaited(refreshUnread());
    });
    FirebaseMessaging.onMessageOpenedApp.listen((msg) => open(msg.data));
    final first = await m.getInitialMessage().catchError((_) => null);
    if (first != null) _pending = linkOf(first.data);

    Supabase.instance.client.auth.onAuthStateChange.listen((s) {
      if (s.session != null &&
          (s.event == AuthChangeEvent.signedIn ||
              s.event == AuthChangeEvent.initialSession)) {
        unawaited(sync());
      }
    });
    LocaleController.instance.addListener(() => unawaited(sync()));
  }

  /// Whether this phone lets the app show alerts.
  static Future<bool> allowed() async {
    if (!_ready) return false;
    final s = await FirebaseMessaging.instance.getNotificationSettings();
    return s.authorizationStatus == AuthorizationStatus.authorized ||
        s.authorizationStatus == AuthorizationStatus.provisional;
  }

  /// Asks the phone for permission (Android 13+ shows a dialog), then saves
  /// the token. Returns whether alerts are allowed.
  static Future<bool> askPermission() async {
    if (!_ready) return false;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_askedKey, true);
    final s = await FirebaseMessaging.instance.requestPermission();
    final ok =
        s.authorizationStatus == AuthorizationStatus.authorized ||
        s.authorizationStatus == AuthorizationStatus.provisional;
    if (ok) await sync();
    return ok;
  }

  /// Asks once, the first time the member reaches the home page.
  static Future<void> askOnce() async {
    if (!_ready) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_askedKey) ?? false) return;
    await askPermission();
  }

  /// Saves this phone's token (and language) for the signed-in member.
  static Future<void> sync() async {
    if (!_ready || Supabase.instance.client.auth.currentSession == null) {
      return;
    }
    try {
      if (!await allowed()) return;
      // ignore: deprecated_member_use
      _token ??= await FirebaseMessaging.instance.getToken();
      await _register();
    } catch (e) {
      debugPrint('Push sync failed: $e');
    }
  }

  static Future<void> _register() async {
    final token = _token;
    if (token == null || Supabase.instance.client.auth.currentSession == null) {
      return;
    }
    await Supabase.instance.client.rpc(
      'register_push_device',
      params: {
        'p_token': token,
        'p_platform': 'android',
        'p_lang': LocaleController.instance.languageCode,
      },
    );
  }

  /// Call before signing out: this phone stops receiving the member's alerts.
  static Future<void> unregister() async {
    if (!_ready) return;
    try {
      // ignore: deprecated_member_use
      final token = _token ?? await FirebaseMessaging.instance.getToken();
      if (token == null) return;
      await Supabase.instance.client
          .rpc('unregister_push_device', params: {'p_token': token})
          .timeout(const Duration(seconds: 5));
    } catch (e) {
      debugPrint('Push unregister failed: $e');
    }
  }

  /// The page or web address an alert points to.
  @visibleForTesting
  static String? linkOf(Map<String, dynamic> data) {
    final route = data['route'];
    if (route is String && route.startsWith('/') && !route.startsWith('//')) {
      return route;
    }
    final url = data['url'];
    if (url is String && url.startsWith('https://')) return url;
    return null;
  }

  /// Opens what an alert points to.
  static void open(Map<String, dynamic> data) => _openLink(linkOf(data));

  static void _openLink(String? link) {
    if (link == null) return;
    if (link.startsWith('https://')) {
      unawaited(
        launchUrl(Uri.parse(link), mode: LaunchMode.externalApplication),
      );
    } else {
      openRoute?.call(link);
    }
  }

  /// The page from an alert tapped while the app was closed, once.
  static String? takePending() {
    final p = _pending;
    _pending = null;
    return p;
  }

  /// The same alert as when the app is closed: in the phone's notification
  /// area, with sound, on the "impact365" channel.
  static Future<void> _showNow(RemoteMessage msg) async {
    final n = msg.notification;
    if (n == null) return;
    await _local.show(
      id: msg.hashCode,
      title: n.title,
      body: n.body,
      payload: linkOf(msg.data),
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'impact365',
          'IMPACT-365',
          icon: 'ic_notification',
          color: Color(0xFF3B1E7B),
          importance: Importance.high,
          priority: Priority.high,
        ),
      ),
    );
  }

  /// Recounts the bell number. Quietly keeps the old number when offline.
  static Future<void> refreshUnread() async {
    try {
      final db = Supabase.instance.client;
      final uid = db.auth.currentUser?.id;
      if (uid == null) return;
      final prefs = await SharedPreferences.getInstance();
      final seen = prefs.getString(_seenKey);
      final (replies, news) = await (
        // Leader replies in MY conversations that I have not read (leaders
        // can read every conversation, so filter on the owner).
        db
            .from('messages')
            .select('id, conversations!inner(user_id)')
            .eq('conversations.user_id', uid)
            .eq('is_from_staff', true)
            .neq('sender_id', uid)
            .isFilter('read_at', null)
            .limit(100),
        db
            .from('announcements')
            .select('id')
            .or(
              'lang.is.null,lang.eq.${LocaleController.instance.languageCode}',
            )
            .gt('created_at', seen ?? '1970-01-01')
            .limit(100),
      ).wait;
      newAnnouncements = news.length;
      unread.value = replies.length + news.length;
    } catch (e) {
      debugPrint('Unread count failed: $e');
    }
  }

  /// The member opened the announcements: everything up to [newest] (the
  /// latest one shown, in server time, so a wrong phone clock can't keep it
  /// "new") no longer counts.
  static Future<void> markAnnouncementsSeen(DateTime? newest) async {
    if (newest == null) return;
    final prefs = await SharedPreferences.getInstance();
    final old = DateTime.tryParse(prefs.getString(_seenKey) ?? '');
    if (old == null || newest.isAfter(old)) {
      await prefs.setString(_seenKey, newest.toUtc().toIso8601String());
    }
    await refreshUnread();
  }
}
