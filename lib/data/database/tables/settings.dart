import 'package:drift/drift.dart';

class Settings extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get theme =>
      text().withDefault(const Constant('system'))();

  TextColumn get fontFamily =>
      text().withDefault(const Constant('NotoSansArabic'))();

  RealColumn get fontSize =>
      real().withDefault(const Constant(18))();

  RealColumn get lineHeight =>
      real().withDefault(const Constant(1.8))();
}