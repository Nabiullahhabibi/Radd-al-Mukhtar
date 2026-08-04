import 'package:drift/drift.dart';

import 'chapters.dart';

class Topics extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get chapterId => integer().references(Chapters, #id)();

  TextColumn get number => text()();

  TextColumn get titleAr => text()();

  TextColumn get titlePs => text()();

  TextColumn get contentAr => text()();

  TextColumn get contentPs => text()();

  IntColumn get startPage => integer()();

  IntColumn get endPage => integer()();

  IntColumn get sortOrder => integer()();
}