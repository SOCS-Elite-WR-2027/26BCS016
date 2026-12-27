import 'package:flutter/material.dart';

import '../models/enums.dart';

/// Material 3 light and dark theme definitions for ConfideCircle.
///
/// Uses a calm sage-teal palette, soft off-white/slate surfaces, generous
/// rounding, and comfortable line-height typography for relaxed reading.
class AppTheme {
  AppTheme._();

  static const Color _seedColor = Color(0xFF3B7A72);
  static const Color _lightBackground = Color(0xFFF7F9F7);
  static const Color _lightSurfaceLow = Color(0xFFFFFFFF);
  static const Color _darkBackground = Color(0xFF111615);
  static const Color _darkSurfaceLow = Color(0xFF1A2220);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.light,
      surface: _lightBackground,
    );
    return _buildTheme(
      scheme: scheme,
      scaffoldBackground: _lightBackground,
      cardColor: _lightSurfaceLow,
    );
  }

  static ThemeData dark() {
    final scheme = ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: Brightness.dark,
      surface: _darkBackground,
    );
    return _buildTheme(
      scheme: scheme,
      scaffoldBackground: _darkBackground,
      cardColor: _darkSurfaceLow,
    );
  }

  static ThemeData _buildTheme({
    required ColorScheme scheme,
    required Color scaffoldBackground,
    required Color cardColor,
  }) {
    final baseText = Typography.material2021().englishLike;
    final textTheme = baseText.copyWith(
      headlineSmall: baseText.headlineSmall?.copyWith(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.3,
        letterSpacing: -0.2,
        color: scheme.onSurface,
      ),
      titleLarge: baseText.titleLarge?.copyWith(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        height: 1.35,
        color: scheme.onSurface,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
        color: scheme.onSurface,
      ),
      bodyLarge: baseText.bodyLarge?.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.55,
        color: scheme.onSurface,
      ),
      bodyMedium: baseText.bodyMedium?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: scheme.onSurfaceVariant,
      ),
      labelLarge: baseText.labelLarge?.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.1,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: scaffoldBackground,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: scaffoldBackground,
        foregroundColor: scheme.onSurface,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.titleLarge,
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.55),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: scheme.outlineVariant.withValues(alpha: 0.65),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: scheme.primary, width: 1.5),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 48),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: cardColor,
        elevation: 0,
        height: 72,
        indicatorColor: scheme.primaryContainer,
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle>(
          (Set<WidgetState> states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontSize: 12,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected ? scheme.onSurface : scheme.onSurfaceVariant,
            );
          },
        ),
      ),
      chipTheme: ChipThemeData(
        shape: const StadiumBorder(),
        side: BorderSide.none,
        labelStyle: textTheme.labelMedium,
      ),
    );
  }

  /// Soft, readable accent colors for each student life category.
  static Color categoryColor(JournalCategory category, Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    switch (category) {
      case JournalCategory.studies:
        return isDark ? const Color(0xFF9FB4F5) : const Color(0xFF3E5BA9);
      case JournalCategory.friends:
        return isDark ? const Color(0xFF8CD6C9) : const Color(0xFF2B7A6E);
      case JournalCategory.family:
        return isDark ? const Color(0xFFF0BE7C) : const Color(0xFFA66321);
    }
  }

  static String categoryLabel(JournalCategory category) {
    switch (category) {
      case JournalCategory.studies:
        return 'Studies';
      case JournalCategory.friends:
        return 'Friends';
      case JournalCategory.family:
        return 'Family';
    }
  }

  static IconData categoryIcon(JournalCategory category) {
    switch (category) {
      case JournalCategory.studies:
        return Icons.menu_book_rounded;
      case JournalCategory.friends:
        return Icons.people_outline_rounded;
      case JournalCategory.family:
        return Icons.home_outlined;
    }
  }

  static String moodLabel(MoodType mood) {
    switch (mood) {
      case MoodType.calm:
        return 'Calm';
      case MoodType.happy:
        return 'Happy';
      case MoodType.hopeful:
        return 'Hopeful';
      case MoodType.stressed:
        return 'Stressed';
      case MoodType.overwhelmed:
        return 'Overwhelmed';
      case MoodType.anxious:
        return 'Anxious';
    }
  }

  static IconData moodIcon(MoodType mood) {
    switch (mood) {
      case MoodType.calm:
        return Icons.spa_outlined;
      case MoodType.happy:
        return Icons.wb_sunny_outlined;
      case MoodType.hopeful:
        return Icons.auto_awesome_outlined;
      case MoodType.stressed:
        return Icons.waves_rounded;
      case MoodType.overwhelmed:
        return Icons.cloud_outlined;
      case MoodType.anxious:
        return Icons.air_rounded;
    }
  }
}
