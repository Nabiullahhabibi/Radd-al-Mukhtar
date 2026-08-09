import 'package:drift/drift.dart';

import 'topics.dart';

class Bookmarks extends Table {
  // ---------------------------------------------------------------------------
  // ID
  // ---------------------------------------------------------------------------

  IntColumn get id => integer().autoIncrement()();

  // ---------------------------------------------------------------------------
  // Topic
  // ---------------------------------------------------------------------------

  /// The topic this bookmark belongs to.
  ///
  /// A topic can only have one bookmark.
  IntColumn get topicId =>
      integer()
          .references(Topics, #id)
          .unique()();

  // ---------------------------------------------------------------------------
  // Created At
  // ---------------------------------------------------------------------------

  /// When the bookmark was created.
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)();
}