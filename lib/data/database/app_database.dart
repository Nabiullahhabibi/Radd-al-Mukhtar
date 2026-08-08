import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import 'tables/books.dart';
import 'tables/bookmarks.dart';
import 'tables/chapters.dart';
import 'tables/references.dart';
import 'tables/settings.dart';
import 'tables/topics.dart';

import 'daos/book_dao.dart';
import 'daos/chapter_dao.dart';
import 'daos/topic_dao.dart';
import 'daos/bookmark_dao.dart';
import 'daos/settings_dao.dart';

import 'database_constants.dart';


part 'app_database.g.dart';


@DriftDatabase(
  tables: [
    Books,
    Chapters,
    Topics,
    References,
    Bookmarks,
    Settings,
  ],

  daos: [
    BookDao,
    ChapterDao,
    TopicDao,
    BookmarkDao,
    SettingsDao,
  ],
)
class AppDatabase extends _$AppDatabase {

  AppDatabase()
      : super(
          _openConnection(),
        );


  @override
  int get schemaVersion =>
      DatabaseConstants.schemaVersion;


  @override
  MigrationStrategy get migration =>
      MigrationStrategy(

        onCreate: (m) async {
          await m.createAll();
        },


        onUpgrade: (m, from, to) async {

          // Future migrations

        },


        beforeOpen: (details) async {

          // Future initialization

        },

      );
}



LazyDatabase _openConnection() {

  return LazyDatabase(
    () async {

      final directory =
          await getApplicationDocumentsDirectory();


      final file =
          File(
            p.join(
              directory.path,
              DatabaseConstants.databaseName,
            ),
          );


      return NativeDatabase.createInBackground(
        file,
      );
    },
  );

}