import 'package:flutter/material.dart';

import 'transitions.dart';

/// IMPACT-365 brand colors.
/// Core palette: deep purple #3B1E7B, gold #D4AF37, warm white #F9F9F6.
/// The other shades are derived from those three.
class AppColors {
  // Core palette
  static const deepPurple = Color(0xFF3B1E7B);
  static const gold = Color(0xFFD4AF37);
  static const warmWhite = Color(0xFFF9F9F6);

  // Shades used across the UI
  static const purple = deepPurple;
  static const purpleDark = Color(0xFF26124F);
  static const purpleLight = Color(0xFF5B3BA3);
  static const lavender = Color(0xFFEEEAF6);
  static const goldLight = Color(0xFFEAD58C);
  static const goldDark = Color(0xFFA8871F);
  static const cream = warmWhite;
  static const beige = Color(0xFFF2EFE7);
  static const ink = Color(0xFF1C1433);
  static const muted = Color(0xFF6B6680);
  static const border = Color(0xFFE6E3DA);
  static const danger = Color(0xFFC0392B);
}

/// IMPACT-365 typography.
///
/// Source Sans 3 for the interface and Source Serif 4 (italic) for Bible
/// verses: two members of one family, drawn to be used together, with every
/// letter French and Yoruba need (ẹ, ọ, ṣ, ǹ and the tone marks).
///
/// One scale for the whole app: pick the role, never a size or a weight.
/// Weight goes down step by step with importance:
/// * 700 Bold: page titles and numbers, the first thing the eye finds.
/// * 600 SemiBold: section headings, card and item titles, buttons.
/// * 500 Medium: chips, tabs, links and small labels.
/// * 400 Regular: everything that is read or explains (body, subtitles,
///   descriptions, dates), secondary text in [AppColors.muted].
/// Sentence case everywhere; small text is never tracked.
///
/// | Role          | Size/line | Weight | Used for                                  |
/// |---------------|-----------|--------|-------------------------------------------|
/// | display       | 30/36     | 700    | Welcome and onboarding heroes             |
/// | headline      | 26/32     | 700    | Tab page titles, big greeting             |
/// | titleLarge    | 21/26     | 600    | Page titles in the top bar, hero cards    |
/// | titleMedium   | 18/24     | 600    | Section headings                          |
/// | titleSmall    | 16/22     | 600    | Card and list item titles                 |
/// | bodyLarge     | 17/26     | 400    | Reading text (devotions, long paragraphs) |
/// | bodyMedium    | 16/23     | 400    | Default text                              |
/// | bodyStrong    | 16/23     | 500    | A few emphasised words inside body text   |
/// | bodySmall     | 14/19     | 400    | Subtitles and secondary text              |
/// | caption       | 13/17     | 400    | Meta: times, counters, stat labels        |
/// | stat          | 24/28     | 700    | Numbers in stat tiles and dates           |
/// | labelLarge    | 16/20     | 600    | Buttons                                   |
/// | labelMedium   | 14/18     | 500    | Chips, tabs, navigation, small links      |
/// | labelSmall    | 12/16     | 600    | Tiny badges and counters                  |
/// | scripture     | 18/27     | 400 i  | Bible verse text (serif italic)           |
/// | scriptureLarge| 21/30     | 400 i  | Featured verse                            |
/// | scriptureRef  | 14/18     | 600    | Verse reference ("Jean 3:16")             |
class AppText {
  static const fontFamily = 'SourceSans3';
  static const scriptureFamily = 'SourceSerif4';

  static const display = TextStyle(
    fontFamily: fontFamily,
    fontSize: 30,
    height: 36 / 30,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );
  static const headline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 26,
    height: 32 / 26,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.3,
  );
  static const titleLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 21,
    height: 26 / 21,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );
  static const titleMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 18,
    height: 24 / 18,
    fontWeight: FontWeight.w600,
  );
  static const titleSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 22 / 16,
    fontWeight: FontWeight.w600,
  );
  static const bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 17,
    height: 26 / 17,
    fontWeight: FontWeight.w400,
  );
  static const bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 23 / 16,
    fontWeight: FontWeight.w400,
  );
  static const bodyStrong = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 23 / 16,
    fontWeight: FontWeight.w500,
  );
  static const bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 19 / 14,
    fontWeight: FontWeight.w400,
  );
  static const caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    height: 17 / 13,
    fontWeight: FontWeight.w400,
  );
  static const stat = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    height: 28 / 24,
    fontWeight: FontWeight.w700,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static const labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 20 / 16,
    fontWeight: FontWeight.w600,
  );
  static const labelMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 18 / 14,
    fontWeight: FontWeight.w500,
  );
  static const labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w600,
  );
  static const scripture = TextStyle(
    fontFamily: scriptureFamily,
    fontSize: 18,
    height: 27 / 18,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
  );
  static const scriptureLarge = TextStyle(
    fontFamily: scriptureFamily,
    fontSize: 21,
    height: 30 / 21,
    fontWeight: FontWeight.w400,
    fontStyle: FontStyle.italic,
  );

  static const scriptureRef = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    height: 18 / 14,
    fontWeight: FontWeight.w600,
  );

  /// Material text theme built from the scale above.
  static TextTheme textTheme(Color color) => TextTheme(
    displayLarge: display.copyWith(fontSize: 44, height: 52 / 44),
    displayMedium: display.copyWith(fontSize: 38, height: 46 / 38),
    displaySmall: display,
    headlineLarge: headline.copyWith(fontSize: 32, height: 38 / 32),
    headlineMedium: headline,
    headlineSmall: headline.copyWith(fontSize: 24, height: 30 / 24),
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  ).apply(bodyColor: color, displayColor: color);
}

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    fontFamily: AppText.fontFamily,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.purple,
      primary: AppColors.purple,
      secondary: AppColors.gold,
      surface: AppColors.cream,
    ),
    scaffoldBackgroundColor: AppColors.cream,
    // Quick WhatsApp-like page changes (see core/transitions.dart).
    pageTransitionsTheme: const PageTransitionsTheme(
      builders: {
        TargetPlatform.android: QuickSlidePageTransitionsBuilder(),
        TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
      },
    ),
  );

  final text = AppText.textTheme(AppColors.ink);

  return base.copyWith(
    textTheme: text,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.cream,
      foregroundColor: AppColors.ink,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
      titleTextStyle: AppText.titleLarge.copyWith(color: AppColors.ink),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      hintStyle: AppText.bodyMedium.copyWith(color: AppColors.muted),
      labelStyle: AppText.bodyMedium.copyWith(color: AppColors.muted),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.purple, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.danger),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.danger, width: 1.5),
      ),
      errorStyle: AppText.caption.copyWith(color: AppColors.danger),
      prefixIconColor: WidgetStateColor.resolveWith(
        (s) => s.contains(WidgetState.focused)
            ? AppColors.purple
            : AppColors.muted,
      ),
      suffixIconColor: AppColors.muted,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.purple,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: AppText.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.purple,
        minimumSize: const Size.fromHeight(52),
        side: const BorderSide(color: AppColors.purple),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: AppText.labelLarge,
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(Colors.white),
      trackColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.selected)
            ? AppColors.purple
            : AppColors.border,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(textStyle: AppText.labelMedium),
    ),
    tabBarTheme: const TabBarThemeData(
      labelStyle: AppText.labelMedium,
      unselectedLabelStyle: AppText.labelMedium,
    ),
    chipTheme: const ChipThemeData(labelStyle: AppText.labelMedium),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.purple,
      contentTextStyle: AppText.bodyMedium.copyWith(color: Colors.white),
    ),
  );
}
