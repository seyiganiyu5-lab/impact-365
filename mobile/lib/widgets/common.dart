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
