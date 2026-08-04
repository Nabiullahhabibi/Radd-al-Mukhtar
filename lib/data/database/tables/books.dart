import 'package:drift/drift.dart';

class Books extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get titleAr => text()();

  TextColumn get titlePs => text()();

  TextColumn get author => text()();

  TextColumn get description => text().nullable()();

  TextColumn get coverImage => text().nullable()();

  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
}