import 'package:flutter/material.dart';

/// Global theme constants used throughout the application.
///
/// This file contains only constant values that define the
/// application's design foundation.
///
/// Do NOT place colors, text styles, widgets, or business logic here.
abstract final class ThemeConstants {
  ThemeConstants._();

  // ==========================================================
  // Font Families
  // ==========================================================

  static const String arabicFontFamily = 'Amiri';

  static const String uiFontFamily = 'NotoSansArabic';

  // ==========================================================
  // Reader Font Sizes
  // ==========================================================

  static const double defaultReaderFontSize = 20;

  static const double minReaderFontSize = 16;

  static const double maxReaderFontSize = 34;

  // ==========================================================
  // UI Font Sizes
  // ==========================================================

  static const double defaultUiFontSize = 16;

  // ==========================================================
  // Line Heights
  // ==========================================================

  static const double defaultReaderLineHeight = 1.8;

  static const double defaultUiLineHeight = 1.4;

  // ==========================================================
  // Animation Durations
  // ==========================================================

  static const Duration fastAnimation = Duration(milliseconds: 150);

  static const Duration mediumAnimation = Duration(milliseconds: 200);

  static const Duration slowAnimation = Duration(milliseconds: 300);

  // ==========================================================
  // Reader Settings
  // ==========================================================

  static const double defaultParagraphSpacing = 12;

  static const double defaultContentPadding = 16;

  // ==========================================================
  // App
  // ==========================================================

  static const String appName = 'Radd al-Mukhtar';

  static const bool enableMaterial3 = true;
}