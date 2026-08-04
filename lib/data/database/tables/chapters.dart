import 'package:drift/drift.dart';

import 'books.dart';

class Chapters extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get bookId => integer().references(Books, #id)();

  TextColumn get number => text()();

  TextColumn get titleAr => text()();

  TextColumn get titlePs => text()();

  IntColumn get sortOrder => integer()();
}