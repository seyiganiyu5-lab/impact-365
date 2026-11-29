import 'package:flutter/material.dart';

import '../../core/theme.dart';
import '../../data/models.dart';
import '../../widgets/common.dart';

String categoryLabel(BuildContext context, HelpCategory c) {
  final l = context.l10n;
  return switch (c) {
    HelpCategory.prayer => l.catPrayer,
    HelpCategory.financial => l.catFinancial,
    HelpCategory.health => l.catHealth,
    HelpCategory.emotional => l.catEmotional,
    HelpCategory.studiesWork => l.catStudiesWork,
    HelpCategory.other => l.catOther,
  };
}

IconData categoryIcon(HelpCategory c) => switch (c) {
  HelpCategory.prayer => Icons.volunteer_activism_rounded,
  HelpCategory.financial => Icons.payments_outlined,
  HelpCategory.health => Icons.monitor_heart_outlined,
  HelpCategory.emotional => Icons.favorite_border_rounded,
  HelpCategory.studiesWork => Icons.school_outlined,
  HelpCategory.other => Icons.more_horiz_rounded,
};

String statusLabel(BuildContext context, String status) {
  final l = context.l10n;
  return switch (status) {
    'open' => l.statusOpen,
    'in_progress' => l.statusInProgress,
    'resolved' => l.statusResolved,
    'closed' => l.statusClosed,
    _ => status,
  };
}

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.status});

  final String status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'resolved' || 'closed' => const Color(0xFF2E7D4F),
      'in_progress' => AppColors.goldDark,
      _ => AppColors.deepPurple,
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        statusLabel(context, status),
        style: AppText.caption.copyWith(color: color),
      ),
    );
  }
}

/// The category's icon in a soft circle.
class CategoryBadge extends StatelessWidget {
  const CategoryBadge({super.key, required this.category, this.size = 40});

  final HelpCategory category;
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
      child: Icon(
        categoryIcon(category),
        size: size * 0.48,
        color: AppColors.deepPurple,
      ),
    );
  }
}

/// Purple "Dieu voit. La famille agit." card.
class SosBanner extends StatelessWidget {
  const SosBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 18, 18),
      decoration: BoxDecoration(
        color: AppColors.deepPurple,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.sosBannerTitle,
            style: AppText.titleLarge.copyWith(color: AppColors.gold),
          ),
          const SizedBox(height: 8),
          Text(
            l.sosBannerText,
            style: AppText.bodySmall.copyWith(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
