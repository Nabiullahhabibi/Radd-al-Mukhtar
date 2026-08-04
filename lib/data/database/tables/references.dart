import 'package:drift/drift.dart';

import 'topics.dart';

class References extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get topicId => integer().references(Topics, #id)();

  TextColumn get title => text()();

  TextColumn get reference => text()();

  TextColumn get note => text().nullable()();
}