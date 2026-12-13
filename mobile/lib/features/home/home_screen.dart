import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/push.dart';
import '../../core/theme.dart';
import '../../data/models.dart';
import '../../data/repository.dart';
import '../../widgets/common.dart';

/// Everything the home page shows (public so tests can render it).
class HomeData {
  HomeData(this.profile, this.stats, this.devotions, this.bookmarked);
  final Profile profile;
  final UserStats stats;
  final List<Devotion> devotions;

  /// Ids of today's devotions the member saved (changes when they tap the
  /// bookmark).
  final Set<String> bookmarked;

  /// The devotion for the current time of day, or the latest one available.
  Devotion? get current {
    if (devotions.isEmpty) return null;
    final slot = DevotionSlot.current();
    return devotions.where((d) => d.slot == slot).firstOrNull ?? devotions.last;
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with WidgetsBindingObserver {
  late Future<HomeData> _future = _load();
  bool _lastLoadFailed = false;
  StreamSubscription<AuthState>? _authSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    // If loading failed because the connection dropped, try again by
    // itself once the login session is refreshed (connection is back).
    _authSub = Supabase.instance.client.auth.onAuthStateChange.listen((state) {
      if (_lastLoadFailed &&
          (state.event == AuthChangeEvent.tokenRefreshed ||
              state.event == AuthChangeEvent.signedIn)) {
        _refresh();
      }
    }, onError: (_) {});
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // An alert tapped while the app was closed: open its page.
      final pending = Push.takePending();
      if (pending != null) context.push(pending);
      // First visit: ask whether the phone may show the app's alerts.
      unawaited(Push.askOnce());
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _authSub?.cancel();
    super.dispose();
  }

  // ...and when the user comes back to the app.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      if (_lastLoadFailed) _refresh();
      unawaited(Push.refreshUnread());
    }
  }

  Future<HomeData> _load() async {
    unawaited(Push.refreshUnread());
    try {
      final results = await Future.wait([
        Repo.myProfile(),
        Repo.myStats(),
        Repo.todayDevotions(),
      ]);
      final devotions = results[2] as List<Devotion>;
      Set<String> bookmarked;
      try {
        bookmarked = await Repo.bookmarkedDevotionIds(
          devotions.map((d) => d.id).toList(),
        );
      } catch (_) {
        // Bookmarks are optional (e.g. the home migration isn't run yet).
        bookmarked = {};
      }
      _lastLoadFailed = false;
      return HomeData(
        results[0] as Profile,
        results[1] as UserStats,
        devotions,
        bookmarked,
      );
    } catch (_) {
      _lastLoadFailed = true;
      rethrow;
    }
  }

  Future<void> _refresh() async {
    if (!mounted) return;
    setState(() {
      _future = _load();
    });
    try {
      await _future;
    } catch (_) {
      // Shown by AsyncView with a "Réessayer" button.
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.deepPurple,
        body: SafeArea(
          bottom: false,
          child: RefreshIndicator.noSpinner(
            onRefresh: _refresh,
            child: AsyncView<HomeData>(
              skeleton: const HomeSkeleton(),
              future: _future,
              onRetry: _refresh,
              onDark: true,
              builder: (context, data) =>
                  HomeBody(data: data, onReturn: _refresh),
            ),
          ),
        ),
      ),
    );
  }
}

class HomeBody extends StatelessWidget {
  const HomeBody({super.key, required this.data, required this.onReturn});

  final HomeData data;
  final VoidCallback onReturn;

  /// Day of the member's 365-day journey (starts again after a year).
  int get _journeyDay => ((data.stats.daysSinceJoin - 1) % 365) + 1;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final name = data.profile.firstName.isEmpty
        ? l.homeGreetingDefault
        : data.profile.firstName;

    return Column(
      children: [
        // Fixed header: streak · notifications, then the logo with the
        // name and tagline. Only what is below scrolls.
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
          child: Column(
            children: [
              Row(
                children: [
                  _StreakChip(streak: data.stats.streak),
                  const Spacer(),
                  const _Bell(),
                ],
              ),
              const _HomeLogo(),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            // The page scrolls behind the floating bar; the last cards still
            // end above it.
            padding: EdgeInsets.fromLTRB(
              20,
              16,
              20,
              28 + MediaQuery.paddingOf(context).bottom,
            ),
            children: [
              // Greeting: subtitle regular, tagline bold.
              Text(
                l.homeHello(name),
                style: AppText.bodyLarge.copyWith(color: Colors.white70),
              ),
              const SizedBox(height: 6),
              Text(
                l.homeTagline,
                style: AppText.headline.copyWith(
                  color: Colors.white,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 18),
              _JourneyProgress(day: _journeyDay),
              const SizedBox(height: 20),

              _DevotionHero(
                devotion: data.current,
                initiallySaved:
                    data.current != null &&
                    data.bookmarked.contains(data.current!.id),
                onSavedChanged: (id, saved) => saved
                    ? data.bookmarked.add(id)
                    : data.bookmarked.remove(id),
                onReturn: onReturn,
              ),
              const SizedBox(height: 16),
              _FaithJourneyCard(stats: data.stats),
              const SizedBox(height: 24),

              Text(
                l.homeToday,
                style: AppText.titleMedium.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 12),
              LayoutBuilder(
                builder: (context, box) {
                  final labels = [
                    l.homeYourWord,
                    l.homeYourPrayer,
                    l.homeYourImpact,
                  ];
                  // One size for all three labels: the largest that lets
                  // the longest one fit, so they always match.
                  final cardWidth = (box.maxWidth - 2 * _TodayCard.gap) / 3;
                  final style = _TodayCard.labelSizeFor(
                    context,
                    labels,
                    cardWidth - _TodayCard.reserved,
                  );
                  return IntrinsicHeight(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _TodayCard(
                          icon: Icons.menu_book_outlined,
                          label: labels[0],
                          style: style,
                          onTap: () => context.go('/word'),
                        ),
                        const SizedBox(width: _TodayCard.gap),
                        _TodayCard(
                          icon: Icons.volunteer_activism_outlined,
                          label: labels[1],
                          style: style,
                          onTap: () => context.go('/prayer'),
                        ),
                        const SizedBox(width: _TodayCard.gap),
                        _TodayCard(
                          icon: Icons.handshake_outlined,
                          label: labels[2],
                          style: style,
                          onTap: () => context.go('/impact'),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- header

class _HomeLogo extends StatelessWidget {
  const _HomeLogo();

  @override
  Widget build(BuildContext context) {
    // Shrinks instead of overflowing on very narrow phones / large text.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 60,
            height: 60,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const BrandMark(size: 44),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'IMPACT-365',
                style: AppText.headline.copyWith(color: Colors.white),
              ),
              Text(
                context.l10n.appTagline,
                style: AppText.bodySmall.copyWith(color: AppColors.gold),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StreakChip extends StatelessWidget {
  const _StreakChip({required this.streak});

  final int streak;

  @override
  Widget build(BuildContext context) {
    final lit = streak > 0;
    return Tooltip(
      message: context.l10n.homeStreakTooltip,
      child: Material(
        color: Colors.white.withValues(alpha: 0.12),
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: () => _showStreakSheet(context),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 7, 14, 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.local_fire_department_rounded,
                  size: 22,
                  color: lit ? AppColors.gold : Colors.white54,
                ),
                const SizedBox(width: 4),
                Text(
                  '$streak',
                  style: AppText.labelLarge.copyWith(color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showStreakSheet(BuildContext context) {
    final l = context.l10n;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      backgroundColor: AppColors.warmWhite,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: AppColors.goldLight,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.local_fire_department_rounded,
                  size: 46,
                  color: streak > 0 ? AppColors.goldDark : AppColors.muted,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                l.homeStreakTitle(streak),
                textAlign: TextAlign.center,
                style: AppText.titleLarge.copyWith(color: AppColors.deepPurple),
              ),
              const SizedBox(height: 8),
              Text(
                l.homeStreakText,
                textAlign: TextAlign.center,
                style: AppText.bodyMedium.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _JourneyProgress extends StatelessWidget {
  const _JourneyProgress({required this.day});

  final int day;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Column(
      children: [
        Row(
          children: [
            const Icon(
              Icons.calendar_month_rounded,
              size: 20,
              color: AppColors.gold,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                l.homeDayCounter(day),
                style: AppText.bodyMedium.copyWith(color: Colors.white),
              ),
            ),
            Text(
              l.homeToday,
              style: AppText.caption.copyWith(color: Colors.white54),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: day / 365,
            minHeight: 6,
            color: AppColors.gold,
            backgroundColor: Colors.white.withValues(alpha: 0.15),
          ),
        ),
      ],
    );
  }
}

// ----------------------------------------------------------- devotion card

class _DevotionHero extends StatefulWidget {
  const _DevotionHero({
    required this.devotion,
    required this.initiallySaved,
    required this.onSavedChanged,
    required this.onReturn,
  });

  final Devotion? devotion;
  final bool initiallySaved;
  final void Function(String id, bool saved) onSavedChanged;
  final VoidCallback onReturn;

  @override
  State<_DevotionHero> createState() => _DevotionHeroState();
}

class _DevotionHeroState extends State<_DevotionHero> {
  late bool _saved = widget.initiallySaved;
  bool _saving = false;

  @override
  void didUpdateWidget(_DevotionHero old) {
    super.didUpdateWidget(old);
    if (old.devotion?.id != widget.devotion?.id) {
      _saved = widget.initiallySaved;
    }
  }

  Future<void> _toggleSaved() async {
    final devotion = widget.devotion;
    if (devotion == null || _saving) return;
    final next = !_saved;
    setState(() {
      _saved = next;
      _saving = true;
    });
    try {
      await Repo.setDevotionBookmark(devotion.id, next);
      widget.onSavedChanged(devotion.id, next);
      if (mounted) {
        context.toast(
          next
              ? context.l10n.homeBookmarkAdded
              : context.l10n.homeBookmarkRemoved,
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() => _saved = !next);
        context.toast(context.errorText(e));
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  String _slotLabel(BuildContext context, DevotionSlot slot) {
    final l = context.l10n;
    return switch (slot) {
      DevotionSlot.morning => l.slotMorning,
      DevotionSlot.afternoon => l.slotAfternoon,
      DevotionSlot.night => l.slotNight,
    };
  }

  /// Width / height of assets/images/home_hero.jpg (1409 × 736).
  static const photoAspect = 1409 / 736;

  IconData _slotIcon(DevotionSlot slot) => switch (slot) {
    DevotionSlot.morning => Icons.wb_twilight_rounded,
    DevotionSlot.afternoon => Icons.wb_sunny_rounded,
    DevotionSlot.night => Icons.nightlight_round,
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final devotion = widget.devotion;
    const fallback = AssetImage('assets/images/home_hero.jpg');

    return Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: AspectRatio(
          // Same shape as the photo, so it is shown whole (not zoomed).
          aspectRatio: _DevotionHeroState.photoAspect,
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Image chosen by the admin, or the default sunrise.
              if (devotion?.imageUrl != null)
                FadeInImage(
                  placeholder: fallback,
                  image: NetworkImage(devotion!.imageUrl!),
                  fit: BoxFit.cover,
                  imageErrorBuilder: (_, _, _) =>
                      const Image(image: fallback, fit: BoxFit.cover),
                )
              else
                const Image(image: fallback, fit: BoxFit.cover),
              // Purple veil, darker on the left where the verse sits, so the
              // text stays readable and the sunrise stays bright.
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      Color(0xB31A0B3D),
                      Color(0x661A0B3D),
                      Color(0x0D1A0B3D),
                    ],
                    stops: [0, 0.55, 1],
                  ),
                ),
              ),
              // Verse of the day: today's devotion verse, or Psalm 118:24
              // while nothing is published.
              Positioned(
                left: 16,
                right: 16,
                top: 48,
                bottom: 52,
                child: _HeroVerse(
                  text: devotion?.verseText ?? l.homeFallbackVerse,
                  reference: devotion?.verseReference ?? l.homeFallbackVerseRef,
                ),
              ),
              if (devotion != null)
                Positioned(
                  top: 12,
                  left: 12,
                  child: _GlassChip(
                    icon: _slotIcon(devotion.slot),
                    label: _slotLabel(context, devotion.slot),
                  ),
                ),
              if (devotion != null)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Tooltip(
                    message: l.homeBookmarkTooltip,
                    child: Material(
                      color: AppColors.deepPurple.withValues(alpha: 0.55),
                      shape: CircleBorder(
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.5),
                        ),
                      ),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: _toggleSaved,
                        child: SizedBox(
                          width: 40,
                          height: 40,
                          child: Icon(
                            _saved
                                ? Icons.bookmark_rounded
                                : Icons.bookmark_border_rounded,
                            color: _saved ? AppColors.gold : Colors.white,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: Align(
                  alignment: Alignment.centerRight,
                  // Opens the Parole tab (today's devotions and the
                  // previous ones).
                  child: _StartButton(
                    label: devotion?.completed ?? false
                        ? l.homeReadAgain
                        : l.homeStartDevotion,
                    done: devotion?.completed ?? false,
                    onPressed: () => context.go('/word'),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroVerse extends StatelessWidget {
  const _HeroVerse({required this.text, required this.reference});

  final String text;
  final String reference;

  static const _shadow = [
    Shadow(color: Color(0x99000000), blurRadius: 10, offset: Offset(0, 1)),
  ];

  static const _verseStyle = TextStyle(
    fontFamily: 'SourceSerif4',
    fontStyle: FontStyle.italic,
    fontSize: 14.5,
    height: 1.3,
    color: Colors.white,
    shadows: _shadow,
  );

  @override
  Widget build(BuildContext context) {
    final refStyle = AppText.scriptureRef.copyWith(
      color: AppColors.gold,
      fontSize: 12,
      letterSpacing: 0.3,
      shadows: _shadow,
    );
    return LayoutBuilder(
      builder: (context, box) {
        // As many verse lines as fit under the reference (1 to 4).
        final scaler = MediaQuery.textScalerOf(context);
        final lineHeight = scaler.scale(14.5) * 1.3;
        final refHeight = scaler.scale(12) * 1.4 + 4;
        // 0 = only the reference fits (small phone with large text).
        final lines = ((box.maxHeight - refHeight) / lineHeight).floor().clamp(
          0,
          4,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          // Starts just under the slot chip (not centred).
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            // Reference first, then the verse.
            Text(reference, maxLines: 1, style: refStyle),
            if (lines > 0) ...[
              const SizedBox(height: 4),
              Flexible(
                child: Text(
                  context.l10n.homeVerseQuote(text),
                  maxLines: lines,
                  overflow: TextOverflow.ellipsis,
                  style: _verseStyle,
                ),
              ),
            ],
          ],
        );
      },
    );
  }
}

class _StartButton extends StatelessWidget {
  const _StartButton({
    required this.label,
    required this.done,
    required this.onPressed,
  });

  final String label;
  final bool done;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.gold,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 9, 8, 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (done) ...[
                const Icon(
                  Icons.check_circle_rounded,
                  size: 15,
                  color: Colors.white,
                ),
                const SizedBox(width: 5),
              ],
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.labelMedium.copyWith(color: Colors.white),
                ),
              ),
              const SizedBox(width: 2),
              const Icon(
                Icons.chevron_right_rounded,
                color: Colors.white,
                size: 18,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassChip extends StatelessWidget {
  const _GlassChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: AppColors.deepPurple.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: AppColors.gold),
          const SizedBox(width: 6),
          Text(label, style: AppText.labelMedium.copyWith(color: Colors.white)),
        ],
      ),
    );
  }
}

// ------------------------------------------------------- faith journey card

class _FaithJourneyCard extends StatelessWidget {
  const _FaithJourneyCard({required this.stats});

  final UserStats stats;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final letters = l.weekdaysShort
        .split(',')
        .map((d) => d.characters.first.toUpperCase())
        .toList();
    final today = DateTime.now().weekday; // 1 = Monday
    final active = stats.activeDaysThisWeek;

    // One row, as in the design: ring · title and text · week bars.
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 14, 14, 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.22)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 64,
            height: 64,
            child: CustomPaint(
              painter: _WeekRingPainter(active: active),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '$active/7',
                      style: AppText.titleSmall.copyWith(
                        color: Colors.white,
                        height: 1.1,
                      ),
                    ),
                    Text(
                      l.homeWeekDays,
                      style: AppText.caption.copyWith(
                        color: Colors.white70,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Stays on one line: shrinks a little on narrow phones.
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    l.homeFaithJourney,
                    maxLines: 1,
                    style: AppText.titleSmall.copyWith(color: AppColors.gold),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  l.homeFaithJourneyText,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  style: AppText.caption.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // This week, Monday → Sunday: bars rise evenly, today in gold.
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              for (var i = 0; i < 7; i++)
                Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 0 : 4),
                  child: _DayBar(
                    letter: letters[i],
                    count: stats.weekActivity[i],
                    index: i,
                    isToday: i + 1 == today,
                    isFuture: i + 1 > today,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DayBar extends StatelessWidget {
  const _DayBar({
    required this.letter,
    required this.count,
    required this.index,
    required this.isToday,
    required this.isFuture,
  });

  final String letter;
  final int count;

  /// 0 = Monday … 6 = Sunday.
  final int index;
  final bool isToday;
  final bool isFuture;

  @override
  Widget build(BuildContext context) {
    // As in the design: bars rise evenly from Monday to Sunday. The colour
    // tells the story: gold = today, light = a day with a devotion or
    // challenge done, dim = nothing done (faint for days still to come).
    const minHeight = 14.0;
    const maxHeight = 38.0;
    final height = minHeight + (maxHeight - minHeight) * index / 6;
    final color = isToday
        ? AppColors.gold
        : count > 0
        ? AppColors.lavender
        : Colors.white.withValues(alpha: isFuture ? 0.08 : 0.18);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
          width: 9,
          height: height,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          letter,
          style: AppText.caption.copyWith(
            color: isToday ? AppColors.gold : Colors.white60,
            fontSize: 10,
          ),
        ),
      ],
    );
  }
}

class _WeekRingPainter extends CustomPainter {
  _WeekRingPainter({required this.active});

  final int active;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 5.0;
    // Visible space between two segments, in pixels.
    const gapPx = 4.0;
    final radius = (math.min(size.width, size.height) - stroke) / 2;
    final ring = Rect.fromCircle(
      center: size.center(Offset.zero),
      radius: radius,
    );
    const sweep = 2 * math.pi / 7;
    // Rounded ends stick out by stroke / 2 on each side, so leave room for
    // them; otherwise neighbouring segments touch.
    final gap = (gapPx + stroke) / radius;
    final track = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 7; i++) {
      track.color = i < active
          ? AppColors.gold
          : Colors.white.withValues(alpha: 0.2);
      // Segment i is centred on its own slot, starting at the top.
      canvas.drawArc(
        ring,
        -math.pi / 2 + i * sweep + gap / 2,
        sweep - gap,
        false,
        track,
      );
    }
  }

  @override
  bool shouldRepaint(_WeekRingPainter old) => old.active != active;
}

// -------------------------------------------------------------- today cards

class _TodayCard extends StatelessWidget {
  const _TodayCard({
    required this.icon,
    required this.label,
    required this.style,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final TextStyle style;
  final VoidCallback onTap;

  static const gap = 10.0;

  /// Card padding (10 + 6) + space (3) + arrow (16) + 1 px safety margin:
  /// the width the label can't use.
  static const reserved = 36.0;

  /// Regular body-small style, shrunk evenly (never below 11) when the
  /// longest label would not fit in [available] pixels.
  static TextStyle labelSizeFor(
    BuildContext context,
    List<String> labels,
    double available,
  ) {
    final base = AppText.bodySmall.copyWith(color: AppColors.ink);
    // Measure exactly as Text will draw it (inherited letter spacing etc.).
    final measured = DefaultTextStyle.of(context).style.merge(base);
    final scaler = MediaQuery.textScalerOf(context);
    var widest = 0.0;
    for (final label in labels) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: measured),
        textDirection: Directionality.of(context),
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      widest = math.max(widest, painter.width);
      painter.dispose();
    }
    if (widest <= available || widest == 0) return base;
    final size = (base.fontSize! * available / widest).clamp(11.0, 13.0);
    // Round down to half a pixel so the longest label surely fits.
    return base.copyWith(fontSize: (size * 2).floorToDouble() / 2);
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: AppColors.warmWhite,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(10, 12, 6, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.lavender,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 20, color: AppColors.deepPurple),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: style,
                      ),
                    ),
                    const SizedBox(width: 3),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: AppColors.muted,
                      size: 16,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Home while it loads, on the purple background.
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return const Skeleton(
      onDark: true,
      child: Padding(
        padding: EdgeInsets.fromLTRB(20, 12, 20, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SkeletonBox(width: 64, height: 36, radius: 18),
            SizedBox(height: 16),
            Center(child: SkeletonBox(width: 200, height: 60, radius: 16)),
            SizedBox(height: 28),
            SkeletonBox.line(width: 120),
            SizedBox(height: 12),
            SkeletonBox.line(width: 260, height: 22),
            SizedBox(height: 28),
            SkeletonBox(height: 180, radius: 20),
            SizedBox(height: 16),
            SkeletonBox(height: 92, radius: 20),
          ],
        ),
      ),
    );
  }
}

/// The bell: opens Messages & Notifications, with the number of unread
/// leader replies and new announcements.
class _Bell extends StatelessWidget {
  const _Bell();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: Push.unread,
      builder: (context, n, _) => IconButton(
        tooltip: context.l10n.inboxTitle,
        onPressed: () async {
          // Only new announcements: open straight on the Notifications tab.
          final onlyNews =
              Push.newAnnouncements > 0 && Push.newAnnouncements == n;
          await context.push(onlyNews ? '/inbox?tab=1' : '/inbox');
          unawaited(Push.refreshUnread());
        },
        icon: Badge(
          isLabelVisible: n > 0,
          label: Text(n > 99 ? '99+' : '$n'),
          backgroundColor: AppColors.gold,
          textColor: AppColors.deepPurple,
          child: const Icon(
            Icons.notifications_none_rounded,
            size: 28,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
