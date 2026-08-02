import 'package:flutter/widgets.dart';

/// Standard spacing values used throughout the application.
///
/// Never use hardcoded spacing values like:
///
/// EdgeInsets.all(17)
///
/// Instead use:
///
/// EdgeInsets.all(AppSpacing.md)
abstract final class AppSpacing {
  AppSpacing._();

  static const double none = 0;

  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 40;
  static const double xxxl = 48;

  // Common EdgeInsets

  static const EdgeInsets screen =
      EdgeInsets.symmetric(horizontal: md, vertical: md);

  static const EdgeInsets card = EdgeInsets.all(md);

  static const EdgeInsets dialog = EdgeInsets.all(lg);

  static const EdgeInsets page = EdgeInsets.all(md);

  static const EdgeInsets reader =
      EdgeInsets.symmetric(horizontal: lg, vertical: xl);
}