import 'package:flutter/widgets.dart';

abstract final class AppRadius {
  AppRadius._();

  static const double none = 0;

  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double pill = 999;

  static const BorderRadius small =
      BorderRadius.all(Radius.circular(sm));

  static const BorderRadius medium =
      BorderRadius.all(Radius.circular(md));

  static const BorderRadius large =
      BorderRadius.all(Radius.circular(lg));

  static const BorderRadius extraLarge =
      BorderRadius.all(Radius.circular(xl));

  static const BorderRadius rounded =
      BorderRadius.all(Radius.circular(pill));
}