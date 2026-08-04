import '../../data/database/app_database.dart';
import '../../data/seed/database_seeder.dart';
import '../../data/seed/seed_loader.dart';

class InitializationService {
  final AppDatabase database;

  InitializationService(this.database);

  Future<void> initialize() async {
    await _seedDatabaseIfNeeded();

    await _createDefaultSettings();

    // Future:
    // await _runMigrations();
    // await _verifyDatabase();
    // await _loadFonts();
  }

  // --------------------------------------------------------
  // Seed Database
  // --------------------------------------------------------

  Future<void> _seedDatabaseIfNeeded() async {
    final hasBooks =
        await (database.select(database.books)..limit(1))
            .getSingleOrNull();

    if (hasBooks != null) {
      return;
    }

    final seeder = DatabaseSeeder(
      database: database,
      loader: SeedLoader(),
    );

    await seeder.seed();
  }

  // --------------------------------------------------------
  // Default Settings
  // --------------------------------------------------------

  Future<void> _createDefaultSettings() async {
    final settings =
        await (database.select(database.settings)..limit(1))
            .getSingleOrNull();

    if (settings != null) {
      return;
    }

    await database.into(database.settings).insert(
          SettingsCompanion.insert(),
        );
  }
}