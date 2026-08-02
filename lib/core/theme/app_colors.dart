import 'package:flutter/material.dart';

/// Centralized application color definitions.
///
/// This class provides:
/// - Light Color Scheme
/// - Dark Color Scheme
/// - Brand Colors
/// - Reader Colors
///
/// Do not use hardcoded colors anywhere else in the project.
abstract final class AppColors {
  AppColors._();

  // ==========================================================
  // Brand Colors
  // ==========================================================

  static const Color primary = Color(0xFF2E7D32);

  static const Color secondary = Color(0xFF388E3C);

  static const Color accent = Color(0xFFC9A227);

  // ==========================================================
  // Reader Colors
  // ==========================================================

  static const Color arabicText = Color(0xFF111111);

  static const Color pashtoText = Color(0xFF2D2D2D);

  static const Color referenceText = Color(0xFF666666);

  // ==========================================================
  // Reader Backgrounds
  // ==========================================================

  static const Color lightReaderBackground = Color(0xFFFDFBF6);

  static const Color darkReaderBackground = Color(0xFF121212);

  // ==========================================================
  // Status Colors
  // ==========================================================

  static const Color success = Color(0xFF2E7D32);

  static const Color warning = Color(0xFFF9A825);

  static const Color error = Color(0xFFD32F2F);

  static const Color info = Color(0xFF1976D2);

  // ==========================================================
  // Light Theme
  // ==========================================================

  static const ColorScheme lightScheme = ColorScheme(
    brightness: Brightness.light,

    primary: Color(0xFF2E7D32),
    onPrimary: Colors.white,

    secondary: Color(0xFF388E3C),
    onSecondary: Colors.white,

    tertiary: Color(0xFFC9A227),
    onTertiary: Colors.black,

    error: Color(0xFFD32F2F),
    onError: Colors.white,

    surface: Color(0xFFFFFFFF),
    onSurface: Color(0xFF1A1A1A),

    surfaceContainerHighest: Color(0xFFF2F2F2),

    outline: Color(0xFFD6D6D6),

    shadow: Colors.black26,

    inverseSurface: Color(0xFF303030),
    onInverseSurface: Colors.white,

    inversePrimary: Color(0xFF81C784),
  );

  // ==========================================================
  // Dark Theme
  // ==========================================================

  static const ColorScheme darkScheme = ColorScheme(
    brightness: Brightness.dark,

    primary: Color(0xFF81C784),
    onPrimary: Colors.black,

    secondary: Color(0xFF66BB6A),
    onSecondary: Colors.black,

    tertiary: Color(0xFFE6C45A),
    onTertiary: Colors.black,

    error: Color(0xFFEF5350),
    onError: Colors.black,

    surface: Color(0xFF121212),
    onSurface: Color(0xFFF2F2F2),

    surfaceContainerHighest: Color(0xFF2A2A2A),

    outline: Color(0xFF5A5A5A),

    shadow: Colors.black,

    inverseSurface: Color(0xFFF2F2F2),
    onInverseSurface: Colors.black,

    inversePrimary: Color(0xFF2E7D32),
  );
}