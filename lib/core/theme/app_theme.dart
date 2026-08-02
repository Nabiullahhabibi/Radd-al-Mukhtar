import 'package:flutter/material.dart';

import '../design_system/app_durations.dart';
import '../design_system/app_elevations.dart';
import '../design_system/app_radius.dart';
import '../design_system/app_spacing.dart';
import 'app_colors.dart';
import 'app_typography.dart';
import 'theme_constants.dart';

/// Global application theme.
///
/// This is the single source of truth for the application's
/// visual appearance.
///
/// Do not hardcode colors, typography, or component styles
/// anywhere else in the application.
abstract final class AppTheme {
  AppTheme._();

  // ==========================================================
  // Light Theme
  // ==========================================================

  static ThemeData get light => _buildTheme(
        colorScheme: AppColors.lightScheme,
        brightness: Brightness.light,
      );

  // ==========================================================
  // Dark Theme
  // ==========================================================

  static ThemeData get dark => _buildTheme(
        colorScheme: AppColors.darkScheme,
        brightness: Brightness.dark,
      );

  // ==========================================================
  // Theme Builder
  // ==========================================================

  static ThemeData _buildTheme({
    required ColorScheme colorScheme,
    required Brightness brightness,
  }) {
    return ThemeData(
      useMaterial3: ThemeConstants.enableMaterial3,

      brightness: brightness,

      colorScheme: colorScheme,

      scaffoldBackgroundColor: colorScheme.surface,

      fontFamily: ThemeConstants.uiFontFamily,

      splashFactory: InkRipple.splashFactory,

      pageTransitionsTheme: const PageTransitionsTheme(),

      appBarTheme: _appBarTheme(colorScheme),

      cardTheme: _cardTheme(colorScheme),

      elevatedButtonTheme: _elevatedButtonTheme(colorScheme),

      outlinedButtonTheme: _outlinedButtonTheme(colorScheme),

      textButtonTheme: _textButtonTheme(colorScheme),

      inputDecorationTheme: _inputTheme(colorScheme),

      searchBarTheme: _searchBarTheme(colorScheme),

      dividerTheme: _dividerTheme(colorScheme),

      dialogTheme: _dialogTheme(colorScheme),

      navigationBarTheme: _navigationBarTheme(colorScheme),

      snackBarTheme: _snackBarTheme(colorScheme),

      textTheme: _textTheme(colorScheme),
    );
  }

  // ==========================================================
  // Text Theme
  // ==========================================================

  static TextTheme _textTheme(ColorScheme colors) {
    return TextTheme(
      displayLarge: AppTypography.pageTitle.copyWith(color: colors.onSurface),
      headlineLarge: AppTypography.sectionTitle.copyWith(color: colors.onSurface),
      titleLarge: AppTypography.cardTitle.copyWith(color: colors.onSurface),
      bodyLarge: AppTypography.body.copyWith(color: colors.onSurface),
      bodyMedium: AppTypography.body.copyWith(color: colors.onSurface),
      bodySmall: AppTypography.caption.copyWith(color: colors.onSurface),
      labelLarge: AppTypography.button.copyWith(color: colors.onPrimary),
    );
  }

  // ==========================================================
  // AppBar
  // ==========================================================

  static AppBarTheme _appBarTheme(ColorScheme colors) {
    return AppBarTheme(
      elevation: AppElevations.none,
      centerTitle: true,
      backgroundColor: colors.surface,
      foregroundColor: colors.onSurface,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: AppTypography.appBarTitle.copyWith(
        color: colors.onSurface,
      ),
    );
  }

  // ==========================================================
  // Card
  // ==========================================================

  static CardThemeData _cardTheme(ColorScheme colors) {
    return CardThemeData(
      elevation: AppElevations.sm,
      color: colors.surface,
      shadowColor: colors.shadow,
      margin: const EdgeInsets.all(AppSpacing.sm),
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.large,
      ),
    );
  }

  // ==========================================================
  // Elevated Button
  // ==========================================================

  static ElevatedButtonThemeData _elevatedButtonTheme(
    ColorScheme colors,
  ) {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        animationDuration: AppDurations.normal,
        minimumSize: const Size(double.infinity, 52),
        elevation: AppElevations.none,
        backgroundColor: colors.primary,
        foregroundColor: colors.onPrimary,
        textStyle: AppTypography.button,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.large,
        ),
      ),
    );
  }

  // ==========================================================
  // Outlined Button
  // ==========================================================

  static OutlinedButtonThemeData _outlinedButtonTheme(
    ColorScheme colors,
  ) {
    return OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 52),
        side: BorderSide(color: colors.primary),
        textStyle: AppTypography.button,
        shape: const RoundedRectangleBorder(
          borderRadius: AppRadius.large,
        ),
      ),
    );
  }

  // ==========================================================
  // Text Button
  // ==========================================================

  static TextButtonThemeData _textButtonTheme(
    ColorScheme colors,
  ) {
    return TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: colors.primary,
        textStyle: AppTypography.button,
      ),
    );
  }

  // ==========================================================
  // Input Decoration
  // ==========================================================

  static InputDecorationTheme _inputTheme(
    ColorScheme colors,
  ) {
    return InputDecorationTheme(
      filled: true,
      fillColor: colors.surfaceContainerHighest,
      contentPadding: AppSpacing.card,
      border: OutlineInputBorder(
        borderRadius: AppRadius.large,
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: AppRadius.large,
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: AppRadius.large,
        borderSide: BorderSide(
          color: colors.primary,
          width: 2,
        ),
      ),
    );
  }

  // ==========================================================
  // Search Bar
  // ==========================================================

  static SearchBarThemeData _searchBarTheme(
    ColorScheme colors,
  ) {
    return SearchBarThemeData(
      backgroundColor:
          WidgetStatePropertyAll(colors.surfaceContainerHighest),
      elevation: const WidgetStatePropertyAll(AppElevations.none),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(
          borderRadius: AppRadius.large,
        ),
      ),
    );
  }

  // ==========================================================
  // Divider
  // ==========================================================

  static DividerThemeData _dividerTheme(
    ColorScheme colors,
  ) {
    return DividerThemeData(
      color: colors.outline,
      thickness: 1,
      space: 24,
    );
  }

  // ==========================================================
  // Dialog
  // ==========================================================

  static DialogThemeData _dialogTheme(
    ColorScheme colors,
  ) {
    return DialogThemeData(
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.extraLarge,
      ),
    );
  }

  // ==========================================================
  // Navigation Bar
  // ==========================================================

  static NavigationBarThemeData _navigationBarTheme(
    ColorScheme colors,
  ) {
    return NavigationBarThemeData(
      backgroundColor: colors.surface,
      indicatorColor: colors.primary.withValues(alpha: 0.15),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          color: states.contains(WidgetState.selected)
              ? colors.primary
              : colors.onSurfaceVariant,
        ),
      ),
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => AppTypography.caption.copyWith(
          color: states.contains(WidgetState.selected)
              ? colors.primary
              : colors.onSurfaceVariant,
        ),
      ),
    );
  }

  // ==========================================================
  // SnackBar
  // ==========================================================

  static SnackBarThemeData _snackBarTheme(
    ColorScheme colors,
  ) {
    return SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: colors.inverseSurface,
      contentTextStyle: AppTypography.body.copyWith(
        color: colors.onInverseSurface,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: AppRadius.large,
      ),
    );
  }
}