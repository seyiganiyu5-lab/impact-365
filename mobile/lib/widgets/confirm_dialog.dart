import 'package:flutter/material.dart';

import '../core/theme.dart';
import 'skeleton.dart';

/// Confirmation for a serious action (sign out, delete account): icon,
/// title and explanation centred, then the action and "Cancel" as two
/// full-width buttons, the action on top where the thumb is.
class ConfirmDialog extends StatelessWidget {
  const ConfirmDialog({
    super.key,
    required this.icon,
    required this.title,
    this.message,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.onConfirm,
    required this.onCancel,
    this.busy = false,
    this.error,
    this.child,
    this.danger = true,
  });

  final IconData icon;
  final String title;
  final String? message;
  final String confirmLabel;
  final String cancelLabel;

  /// Null greys the action out (e.g. the confirmation word is not typed).
  final VoidCallback? onConfirm;
  final VoidCallback? onCancel;
  final bool busy;
  final String? error;

  /// Extra content under the message (e.g. a field).
  final Widget? child;

  /// Red for actions that lose something; purple for good news
  /// (e.g. "my need is met").
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final accent = danger ? AppColors.danger : AppColors.deepPurple;
    return Dialog(
      backgroundColor: AppColors.warmWhite,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 28, 24, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: danger
                      ? AppColors.danger.withValues(alpha: 0.10)
                      : AppColors.lavender,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: accent, size: 24),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppText.titleLarge.copyWith(color: AppColors.ink),
            ),
            if (message != null) ...[
              const SizedBox(height: 8),
              Text(
                message!,
                textAlign: TextAlign.center,
                style: AppText.bodyMedium.copyWith(color: AppColors.muted),
              ),
            ],
            if (child != null) ...[const SizedBox(height: 20), child!],
            if (error != null) ...[
              const SizedBox(height: 12),
              Text(
                error!,
                textAlign: TextAlign.center,
                style: AppText.bodySmall.copyWith(color: AppColors.danger),
              ),
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: busy ? null : onConfirm,
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                disabledBackgroundColor: accent.withValues(alpha: 0.35),
                disabledForegroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: busy ? const ButtonBusy() : Text(confirmLabel),
            ),
            const SizedBox(height: 4),
            TextButton(
              onPressed: busy ? null : onCancel,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.ink,
                minimumSize: const Size.fromHeight(48),
                textStyle: AppText.labelLarge,
              ),
              child: Text(cancelLabel),
            ),
          ],
        ),
      ),
    );
  }
}
