import 'package:flutter/material.dart';

import '../core/theme.dart';
import 'common.dart';

/// "Comment ça fonctionne": a purple card with a gold tab on its top edge
/// and a numbered list of "Label : explanation". Closes with a tap outside
/// or the back button.
Future<void> showHowItWorks(
  BuildContext context, {
  required List<(String label, String text)> items,
  String? heading,
}) {
  return showDialog<void>(
    context: context,
    barrierDismissible: true,
    builder: (_) => HowItWorksCard(items: items, heading: heading),
  );
}

class HowItWorksCard extends StatelessWidget {
  const HowItWorksCard({super.key, required this.items, this.heading});

  final List<(String, String)> items;

  /// Optional line above the list (e.g. "6 jours d'affilée").
  final String? heading;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: SingleChildScrollView(
        child: Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.topCenter,
          children: [
            // The card, pushed down so the tab sits on its edge.
            Container(
              margin: const EdgeInsets.only(top: 18),
              padding: const EdgeInsets.fromLTRB(20, 36, 20, 20),
              decoration: BoxDecoration(
                color: AppColors.deepPurple,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (heading != null) ...[
                    Text(
                      heading!,
                      textAlign: TextAlign.center,
                      style: AppText.titleLarge.copyWith(color: AppColors.gold),
                    ),
                    const SizedBox(height: 16),
                  ],
                  for (final (i, (label, text)) in items.indexed) ...[
                    if (i > 0) const SizedBox(height: 10),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 22,
                          child: Text(
                            '${i + 1}.',
                            style: AppText.bodyMedium.copyWith(
                              color: AppColors.gold,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text.rich(
                            TextSpan(
                              children: [
                                TextSpan(
                                  text: '$label : ',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                                TextSpan(text: text),
                              ],
                            ),
                            style: AppText.bodyMedium.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            // The gold tab.
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.gold,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                l.howItWorks,
                style: AppText.labelLarge.copyWith(color: AppColors.purpleDark),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
