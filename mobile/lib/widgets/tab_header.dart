import 'package:flutter/material.dart';

import '../core/theme.dart';

/// Title at the top of a main tab (Parole, Prière, Impact, Profil):
/// left-aligned, one line, an optional action on the right.
class TabHeader extends StatelessWidget {
  const TabHeader({super.key, required this.title, this.trailing});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12, bottom: 24),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: AppText.headline.copyWith(color: AppColors.deepPurple),
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}
