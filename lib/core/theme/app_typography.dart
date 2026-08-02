import 'package:flutter/material.dart';

import 'theme_constants.dart';

/// Centralized typography system for the application.
///
/// All text styles must be defined here.
///
/// Never create inline TextStyle objects inside widgets.
abstract final class AppTypography {
  AppTypography._();

  // ==========================================================
  // UI Styles
  // ==========================================================

  static const TextStyle appBarTitle = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 22,
    fontWeight: FontWeight.bold,
    height: ThemeConstants.defaultUiLineHeight,
  );

  static const TextStyle pageTitle = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: ThemeConstants.defaultUiLineHeight,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 20,
    fontWeight: FontWeight.w700,
    height: ThemeConstants.defaultUiLineHeight,
  );

  static const TextStyle cardTitle = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: ThemeConstants.defaultUiLineHeight,
  );

  static const TextStyle body = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: ThemeConstants.defaultUiFontSize,
    fontWeight: FontWeight.normal,
    height: ThemeConstants.defaultUiLineHeight,
  );

  static const TextStyle caption = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 14,
    fontWeight: FontWeight.normal,
    height: ThemeConstants.defaultUiLineHeight,
  );

  static const TextStyle button = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  // ==========================================================
  // Reader Styles
  // ==========================================================

  static const TextStyle chapterTitle = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 28,
    fontWeight: FontWeight.bold,
    height: 1.5,
  );

  static const TextStyle topicTitle = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 22,
    fontWeight: FontWeight.bold,
    height: 1.5,
  );

  static const TextStyle arabicTitle = TextStyle(
    fontFamily: ThemeConstants.arabicFontFamily,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    height: 2.0,
  );

  static const TextStyle readerArabic = TextStyle(
    fontFamily: ThemeConstants.arabicFontFamily,
    fontSize: ThemeConstants.defaultReaderFontSize,
    fontWeight: FontWeight.normal,
    height: ThemeConstants.defaultReaderLineHeight,
  );

  static const TextStyle readerPashto = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: ThemeConstants.defaultReaderFontSize,
    fontWeight: FontWeight.normal,
    height: ThemeConstants.defaultReaderLineHeight,
  );

  static const TextStyle reference = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 15,
    fontWeight: FontWeight.w500,
    fontStyle: FontStyle.italic,
    height: 1.6,
  );

  static const TextStyle pageNumber = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 13,
    fontWeight: FontWeight.w500,
  );

  // ==========================================================
  // Search
  // ==========================================================

  static const TextStyle searchResultTitle = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 17,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle searchSnippet = TextStyle(
    fontFamily: ThemeConstants.uiFontFamily,
    fontSize: 15,
    fontWeight: FontWeight.normal,
    height: 1.5,
  );
}