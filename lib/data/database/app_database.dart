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
    LibraryDao,
    ReaderDao,
    BookmarkDao,
    SettingsDao,
  ],
)
class AppDatabase extends _$AppDatabase {
  
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => DatabaseConstants.schemaVersion;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (Migrator m) async {
          await m.createAll();
        },

        onUpgrade: (Migrator m, int from, int to) async {
          // Future database migrations.
        },

        beforeOpen: (details) async {
          // Future database initialization.
        },
      );
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final directory = await getApplicationDocumentsDirectory();

    final file = File(
      p.join(
        directory.path,
        DatabaseConstants.databaseName,
      ),
    );

    return NativeDatabase.createInBackground(file);
  });
}