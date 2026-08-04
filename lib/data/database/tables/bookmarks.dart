import 'package:drift/drift.dart';

import 'topics.dart';

class Bookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get topicId => integer().references(Topics, #id)();

  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}