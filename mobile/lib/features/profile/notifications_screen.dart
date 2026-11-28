import 'dart:async';

import 'package:flutter/material.dart';

import '../../core/push.dart';
import '../../core/theme.dart';
import '../../data/models.dart';
import '../../data/repository.dart';
import '../../widgets/common.dart';
import '../../widgets/page_top_bar.dart';

/// Whether this phone can show the app's alerts.
enum PhoneAlerts {
  /// This version of the app has no alerts set up (no Firebase settings).
  unavailable,

  /// The phone blocks the app's alerts.
  blocked,
  allowed,
}

/// Profil → Notifications: which alerts the member wants.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen>
    with WidgetsBindingObserver {
  NotifyPrefs? _prefs;
  bool _failed = false;
  PhoneAlerts _phone = PhoneAlerts.allowed;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_load());
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // Back from the phone settings: the member may have allowed alerts there.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) unawaited(_checkPhone());
  }

  Future<void> _load() async {
    setState(() => _failed = false);
    await _checkPhone();
    try {
      final p = await Repo.myProfile();
      if (mounted) setState(() => _prefs = p.notify);
    } catch (_) {
      if (mounted) setState(() => _failed = true);
    }
  }

  Future<void> _checkPhone() async {
    final state = !Push.available
        ? PhoneAlerts.unavailable
        : await Push.allowed()
        ? PhoneAlerts.allowed
        : PhoneAlerts.blocked;
    if (state == PhoneAlerts.allowed) unawaited(Push.sync());
    if (mounted) setState(() => _phone = state);
  }

  Future<void> _toggle(NotifyTopic topic, bool on) async {
    final before = _prefs;
    if (before == null) return;
    setState(() => _prefs = before.copyWith(topic, on));
    try {
      await Repo.setNotify(topic, on);
    } catch (_) {
      if (!mounted) return;
      setState(() => _prefs = before);
      context.toast(context.l10n.commonError);
    }
  }

  Future<void> _allow() async {
    await Push.askPermission();
    await _checkPhone();
  }

  @override
  Widget build(BuildContext context) {
    return NotificationsView(
      prefs: _prefs,
      failed: _failed,
      phone: _phone,
      onToggle: _toggle,
      onAllow: _allow,
      onRetry: _load,
    );
  }
}

class NotificationsView extends StatelessWidget {
  const NotificationsView({
    super.key,
    required this.prefs,
    required this.phone,
    required this.onToggle,
    required this.onAllow,
    this.failed = false,
    this.onRetry,
  });

  /// Null while loading.
  final NotifyPrefs? prefs;
  final bool failed;
  final PhoneAlerts phone;
  final void Function(NotifyTopic topic, bool on) onToggle;
  final VoidCallback onAllow;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final p = prefs;
    final rows = [
      (
        NotifyTopic.devotions,
        Icons.wb_twilight_rounded,
        l.notifDevotions,
        l.notifDevotionsSub,
      ),
      (
        NotifyTopic.announcements,
        Icons.campaign_outlined,
        l.notifAnnouncements,
        l.notifAnnouncementsSub,
      ),
      (
        NotifyTopic.messages,
        Icons.chat_bubble_outline_rounded,
        l.notifMessages,
        l.notifMessagesSub,
      ),
      (NotifyTopic.sos, Icons.shield_outlined, l.notifSos, l.notifSosSub),
    ];

    return Scaffold(
      backgroundColor: AppColors.warmWhite,
      body: SafeArea(
        child: Column(
          children: [
            PageTopBar(title: l.profileNotifications),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
                children: [
                  Center(
                    child: Container(
                      width: 72,
                      height: 72,
                      decoration: const BoxDecoration(
                        color: AppColors.lavender,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.notifications_active_outlined,
                        color: AppColors.deepPurple,
                        size: 34,
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    l.notifIntro,
                    textAlign: TextAlign.center,
                    style: AppText.bodyMedium.copyWith(
                      color: AppColors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 20),
                  if (phone == PhoneAlerts.blocked) ...[
                    _BlockedCard(onAllow: onAllow),
                    const SizedBox(height: 16),
                  ],
                  if (phone == PhoneAlerts.unavailable) ...[
                    _Note(
                      icon: Icons.info_outline_rounded,
                      text: l.notifUnavailable,
                    ),
                    if (Push.problem != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(4, 8, 4, 0),
                        child: Text(
                          Push.problem!,
                          style: AppText.caption.copyWith(
                            color: AppColors.muted,
                          ),
                        ),
                      ),
                    const SizedBox(height: 16),
                  ],
                  if (failed)
                    _ErrorCard(onRetry: onRetry)
                  else
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Column(
                        children: [
                          for (final (i, r) in rows.indexed) ...[
                            if (i > 0)
                              const Divider(
                                height: 1,
                                indent: 70,
                                color: AppColors.border,
                              ),
                            _SwitchRow(
                              icon: r.$2,
                              title: r.$3,
                              subtitle: r.$4,
                              value: p?[r.$1],
                              dimmed: phone == PhoneAlerts.blocked,
                              onChanged: (on) => onToggle(r.$1, on),
                            ),
                          ],
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  _Note(icon: Icons.lock_outline_rounded, text: l.notifPrivacy),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.dimmed,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  /// Null while loading.
  final bool? value;
  final bool dimmed;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final v = value;
    return MergeSemantics(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: v == null ? null : () => onChanged(!v),
        child: Opacity(
          opacity: dimmed ? 0.55 : 1,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 10, 14),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: AppColors.lavender,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: AppColors.deepPurple, size: 21),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: AppText.titleSmall.copyWith(
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtitle,
                        style: AppText.bodySmall.copyWith(
                          color: AppColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                if (v == null)
                  const Padding(
                    padding: EdgeInsets.all(14),
                    child: SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: AppColors.deepPurple,
                      ),
                    ),
                  )
                else
                  Switch(
                    value: v,
                    onChanged: onChanged,
                    activeThumbColor: Colors.white,
                    activeTrackColor: AppColors.deepPurple,
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: AppColors.border,
                    trackOutlineColor: const WidgetStatePropertyAll(
                      Colors.transparent,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BlockedCard extends StatelessWidget {
  const _BlockedCard({required this.onAllow});

  final VoidCallback onAllow;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        gradient: AppColors.purpleGradient,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.notifications_off_outlined,
                color: AppColors.gold,
                size: 22,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.notifBlockedTitle,
                      style: AppText.titleSmall.copyWith(color: Colors.white),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l.notifBlockedText,
                      style: AppText.bodySmall.copyWith(color: Colors.white70),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: FilledButton(
              onPressed: onAllow,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.gold,
                foregroundColor: AppColors.purpleDark,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(l.notifAllow, style: AppText.labelLarge),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l.notifBlockedHelp,
            style: AppText.caption.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}

class _Note extends StatelessWidget {
  const _Note({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: BoxDecoration(
        color: AppColors.beige,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: AppColors.goldDark),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: AppText.bodySmall.copyWith(color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({this.onRetry});

  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Text(
            l.commonError,
            textAlign: TextAlign.center,
            style: AppText.bodyMedium.copyWith(color: AppColors.ink),
          ),
          if (onRetry != null) ...[
            const SizedBox(height: 8),
            TextButton(onPressed: onRetry, child: Text(l.commonRetry)),
          ],
        ],
      ),
    );
  }
}
