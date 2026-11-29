import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/theme.dart';
import '../l10n/generated/app_localizations.dart';
import 'skeleton.dart';

export 'skeleton.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  void toast(String message) => ScaffoldMessenger.of(this)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  /// Message for a failed request: "too many attempts" when the server's
  /// rate limit refused it, "no internet" when it never reached the server,
  /// otherwise generic.
  String errorText(Object error) {
    if (error is PostgrestException &&
        (error.code == 'PT429' || error.message == 'rate_limit')) {
      return l10n.errRateLimit;
    }
    if (isOfflineError(error)) return l10n.authErrNetwork;
    return l10n.commonError;
  }
}

/// True when the request never reached Supabase (no internet, Wi-Fi without
/// connection, server unreachable).
bool isOfflineError(Object error) =>
    error is SocketException ||
    error is TimeoutException ||
    error is HandshakeException ||
    error is AuthRetryableFetchException ||
    // package:http's ClientException ("Failed host lookup", "Connection
    // closed", ...) is not a direct dependency, so match it by name.
    error.runtimeType.toString() == 'ClientException' ||
    error.toString().contains('Failed host lookup');

/// "IMPACT-365 — 1 jour 1 impact" logo: the mark plus the name.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.light = false, this.size = 44});

  final bool light;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = light ? Colors.white : AppColors.purple;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        BrandMark(size: size, light: light),
        const SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'IMPACT-365',
              style: AppText.headline.copyWith(
                fontSize: size * 0.5,
                height: 1.1,
                color: color,
              ),
            ),
            Text(
              context.l10n.appTagline,
              style: AppText.caption.copyWith(
                fontSize: size * 0.26,
                color: AppColors.gold,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

/// The IMPACT-365 logo mark (ring + gold star). White on dark backgrounds,
/// purple on light ones.
class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 44, this.light = false});

  final double size;
  final bool light;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      light
          ? 'assets/images/logo_mark_white.png'
          : 'assets/images/logo_mark_purple.png',
      width: size,
      height: size,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
    );
  }
}

/// White rounded card used everywhere in the mockups.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.onTap,
    this.color = Colors.white,
    this.gradient,
    this.margin = const EdgeInsets.only(bottom: 12),
  });

  final Widget child;
  final EdgeInsets padding;
  final EdgeInsets margin;
  final VoidCallback? onTap;
  final Color color;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(16);
    return Padding(
      padding: margin,
      child: Material(
        color: Colors.transparent,
        child: Ink(
          decoration: BoxDecoration(
            color: gradient == null ? color : null,
            gradient: gradient,
            borderRadius: radius,
            border: gradient == null && color == Colors.white
                ? Border.all(color: AppColors.border)
                : null,
          ),
          child: InkWell(
            borderRadius: radius,
            onTap: onTap,
            child: Padding(padding: padding, child: child),
          ),
        ),
      ),
    );
  }
}

/// Icon + title + subtitle + optional badge + chevron row.
class MenuTile extends StatelessWidget {
  const MenuTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.count,
    this.badge,
    this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String title;
  final String? subtitle;
  final int? count;
  final String? badge;
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          IconBubble(icon: icon, light: true),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(child: Text(title, style: AppText.titleSmall)),
                    if (badge != null) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.goldLight.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          badge!,
                          style: AppText.labelSmall.copyWith(
                            color: AppColors.goldDark,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                if (subtitle != null)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      subtitle!,
                      style: AppText.bodySmall.copyWith(color: AppColors.muted),
                    ),
                  ),
              ],
            ),
          ),
          if (count != null)
            Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.lavender,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text('$count', style: AppText.labelMedium),
            ),
          trailing ??
              const Icon(Icons.chevron_right_rounded, color: AppColors.ink),
        ],
      ),
    );
  }
}

class IconBubble extends StatelessWidget {
  const IconBubble({
    super.key,
    required this.icon,
    this.light = false,
    this.size = 44,
  });

  final IconData icon;
  final bool light;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: light ? AppColors.lavender : AppColors.purple,
        shape: light ? BoxShape.rectangle : BoxShape.circle,
        borderRadius: light ? BorderRadius.circular(12) : null,
      ),
      child: Icon(
        icon,
        color: light ? AppColors.purple : AppColors.goldLight,
        size: size * 0.5,
      ),
    );
  }
}

class GoldButton extends StatelessWidget {
  const GoldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon = Icons.chevron_right_rounded,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: onPressed == null ? 0.6 : 1,
      child: Material(
        color: Colors.transparent,
        child: Ink(
          height: 52,
          decoration: BoxDecoration(
            color: AppColors.gold,
            borderRadius: BorderRadius.circular(14),
          ),
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: onPressed,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: AppText.labelLarge.copyWith(color: Colors.white),
                    ),
                  ),
                  Icon(icon, color: Colors.white),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Big centered title + subtitle used at the top of most screens.
class ScreenTitle extends StatelessWidget {
  const ScreenTitle({super.key, required this.title, this.subtitle});

  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: AppText.titleLarge.copyWith(color: AppColors.purple),
        ),
        if (subtitle != null)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(
              subtitle!,
              textAlign: TextAlign.center,
              style: AppText.bodyMedium.copyWith(color: AppColors.muted),
            ),
          ),
      ],
    );
  }
}

/// Dark purple card with a quoted verse.
class VerseBanner extends StatelessWidget {
  const VerseBanner({super.key, required this.text, required this.reference});

  final String text;
  final String reference;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      gradient: AppColors.purpleGradient,
      padding: const EdgeInsets.all(20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.format_quote_rounded,
            color: AppColors.gold,
            size: 32,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  text,
                  style: AppText.scripture.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  reference,
                  style: AppText.scriptureRef.copyWith(color: AppColors.gold),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.message, this.icon});

  final String message;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      child: Column(
        children: [
          EmptyIcon(icon ?? Icons.spa_outlined),
          const SizedBox(height: 16),
          Text(
            message,
            textAlign: TextAlign.center,
            style: AppText.bodyMedium.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}

/// The quiet icon at the top of an empty list: a line icon in a soft circle.
class EmptyIcon extends StatelessWidget {
  const EmptyIcon(this.icon, {super.key, this.size = 64});

  final IconData icon;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.lavender,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: size * 0.44, color: AppColors.deepPurple),
    );
  }
}

/// FutureBuilder with loading / error+retry / data states.
class AsyncView<T> extends StatelessWidget {
  const AsyncView({
    super.key,
    required this.future,
    required this.builder,
    this.onRetry,
    this.onDark = false,
    this.skeleton,
  });

  final Future<T> future;

  /// Shown while loading: grey shapes in the layout of the page.
  /// Default: a list of cards.
  final Widget? skeleton;
  final Widget Function(BuildContext context, T data) builder;
  final VoidCallback? onRetry;

  /// Light skeleton and text, for pages with a purple background.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: future,
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return skeleton ??
              (onDark
                  ? const Skeleton(
                      onDark: true,
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Column(
                          children: [
                            SkeletonBox(height: 120, radius: 16),
                            SizedBox(height: 12),
                            SkeletonBox(height: 72, radius: 16),
                          ],
                        ),
                      ),
                    )
                  : const SkeletonList());
        }
        if (snap.hasError) {
          debugPrint('AsyncView error: ${snap.error}');
          // ListView so pull-to-refresh also works on the error screen.
          return ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            children: [
              SizedBox(
                height: MediaQuery.sizeOf(context).height * 0.6,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          context.errorText(snap.error!),
                          textAlign: TextAlign.center,
                          style: AppText.bodyLarge.copyWith(
                            color: onDark ? Colors.white : AppColors.ink,
                          ),
                        ),
                        // Developer builds only: the technical reason, to help
                        // fix problems. Members never see this.
                        if (kDebugMode) ...[
                          const SizedBox(height: 8),
                          Text(
                            '${snap.error}',
                            textAlign: TextAlign.center,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.caption.copyWith(
                              color: onDark ? Colors.white54 : AppColors.muted,
                            ),
                          ),
                        ],
                        if (onRetry != null)
                          TextButton(
                            onPressed: onRetry,
                            style: onDark
                                ? TextButton.styleFrom(
                                    foregroundColor: AppColors.gold,
                                  )
                                : null,
                            child: Text(context.l10n.commonRetry),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        }
        return builder(context, snap.data as T);
      },
    );
  }
}

/// Text field with a 0/500 counter, like the journal and Holy SOS mockups.
class CountedField extends StatelessWidget {
  const CountedField({
    super.key,
    required this.controller,
    required this.hint,
    this.maxLength = 500,
    this.minLines = 3,
  });

  final TextEditingController controller;
  final String hint;
  final int maxLength;
  final int minLines;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLength: maxLength,
      minLines: minLines,
      maxLines: minLines + 4,
      decoration: InputDecoration(hintText: hint),
    );
  }
}

String formatShortDate(BuildContext context, DateTime d) {
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  final day = DateTime(d.year, d.month, d.day);
  final diff = today.difference(day).inDays;
  if (diff == 0) {
    final t = TimeOfDay.fromDateTime(d.toLocal());
    return MaterialLocalizations.of(
      context,
    ).formatTimeOfDay(t, alwaysUse24HourFormat: true);
  }
  if (diff == 1) return context.l10n.commonYesterday;
  return MaterialLocalizations.of(context).formatShortMonthDay(d.toLocal());
}

/// "Mon 12 May" using the app's own translations (works for Yorùbá too).
String formatDay(BuildContext context, DateTime d) {
  final l = context.l10n;
  final weekday = l.weekdaysShort.split(',')[d.weekday - 1];
  final month = l.monthsShort.split(',')[d.month - 1];
  return '$weekday ${d.day} $month';
}
