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
  static const shadow = Color(0x0F3B1E7B);

  static const purpleGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [purpleDark, purple, purpleLight],
  );

  static const goldGradient = LinearGradient(
    colors: [Color(0xFFE0BF55), Color(0xFFBF9A2A)],
  );

  static const sunsetGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [purpleDark, deepPurple, Color(0xFF7A4E8C), Color(0xFFD4AF37)],
    stops: [0, 0.35, 0.75, 1],
  );
}

/// IMPACT-365 typography.
///
/// Inter is the app font; Source Serif 4 (italic) is used only for Bible
/// verses so Scripture stands apart from the interface.
///
/// One scale for the whole app: pick the role, never a size or a weight.
/// Rules:
/// * Bold (700) only for page titles and numbers (stats, dates).
/// * SemiBold (600) for headings, item titles and buttons.
/// * Medium (500) for chips, tabs and small links.
/// * Everything that explains (subtitles, descriptions, captions, meta) is
///   Regular (400), usually in [AppColors.muted]. Never bold.
/// * Body text has no letter spacing; only the uppercase overline is tracked.
///
/// | Role          | Size/line | Weight | Used for                                  |
/// |---------------|-----------|--------|-------------------------------------------|
/// | display       | 30/36     | 700    | Welcome and onboarding heroes             |
/// | headline      | 24/30     | 700    | Tab page titles, big greeting             |
/// | titleLarge    | 20/26     | 600    | Page titles in the top bar, hero cards    |
/// | titleMedium   | 17/24     | 600    | Section and card headings                 |
/// | titleSmall    | 15/20     | 600    | List item titles                          |
/// | bodyLarge     | 16/24     | 400    | Reading text (devotions, long paragraphs) |
/// | bodyMedium    | 15/22     | 400    | Default text                              |
/// | bodyStrong    | 15/22     | 500    | A few emphasised words inside body text   |
/// | bodySmall     | 13/18     | 400    | Subtitles and secondary text              |
/// | caption       | 12/16     | 400    | Meta: times, counters, stat labels        |
/// | stat          | 22/28     | 700    | Numbers in stat tiles and dates           |
/// | labelLarge    | 15/20     | 600    | Buttons                                   |
/// | labelMedium   | 13/18     | 500    | Chips, tabs, navigation, small links      |
/// | labelSmall    | 11/14     | 600    | Uppercase overlines and tiny badges       |
/// | scripture     | 17/26     | 400 i  | Bible verse text (serif italic)           |
/// | scriptureLarge| 21/30     | 400 i  | Featured verse                            |
/// | scriptureRef  | 13/18     | 500    | Verse reference ("Jean 3:16")             |
class AppText {
  static const fontFamily = 'Inter';
  static const scriptureFamily = 'SourceSerif4';

  static const display = TextStyle(
    fontFamily: fontFamily,
    fontSize: 30,
    height: 36 / 30,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.6,
  );
  static const headline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 24,
    height: 30 / 24,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
  );
  static const titleLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    height: 26 / 20,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.3,
  );
  static const titleMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 17,
    height: 24 / 17,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.2,
  );
  static const titleSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w600,
    letterSpacing: -0.1,
  );
  static const bodyLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    height: 24 / 16,
    fontWeight: FontWeight.w400,
  );
  static const bodyMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    height: 22 / 15,
    fontWeight: FontWeight.w400,
  );
  static const bodyStrong = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    height: 22 / 15,
    fontWeight: FontWeight.w500,
  );
  static const bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w400,
  );
  static const caption = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    height: 16 / 12,
    fontWeight: FontWeight.w400,
  );
  static const stat = TextStyle(
    fontFamily: fontFamily,
    fontSize: 22,
    height: 28 / 22,
    fontWeight: FontWeight.w700,
    letterSpacing: -0.4,
    fontFeatures: [FontFeature.tabularFigures()],
  );
  static const labelLarge = TextStyle(
    fontFamily: fontFamily,
    fontSize: 15,
    height: 20 / 15,
    fontWeight: FontWeight.w600,
  );
  static const labelMedium = TextStyle(
    fontFamily: fontFamily,
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w500,
  );
  static const labelSmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 11,
    height: 14 / 11,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.6,
  );
  static const scripture = TextStyle(
    fontFamily: scriptureFamily,
    fontSize: 17,
    height: 26 / 17,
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
    fontSize: 13,
    height: 18 / 13,
    fontWeight: FontWeight.w500,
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
