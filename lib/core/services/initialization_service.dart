import 'package:flutter/material.dart';

import '../../data/database/app_database.dart';
import '../../data/database/tables/settings.dart';
import '../../data/seed/database_seeder.dart';
import '../../data/seed/seed_loader.dart';


class InitializationService {

  final AppDatabase database;


  InitializationService(
    this.database,
  );


  Future<void> initialize() async {

 debugPrint('INITIALIZATION: started');

  debugPrint('INITIALIZATION: checking database');

    await _seedDatabaseIfNeeded();

  debugPrint('INITIALIZATION: database ready');

    await _createDefaultSettings();
      debugPrint('INITIALIZATION: settings ready');

  debugPrint('INITIALIZATION: completed');

  }


  // ============================================================
  // SEED DATABASE
  // ============================================================

  Future<void> _seedDatabaseIfNeeded() async {

    final existingBook =
        await (
          database.select(
            database.books,
          )..limit(1)
        ).getSingleOrNull();


    if (existingBook != null) {
      return;
    }


    final seeder = DatabaseSeeder(

      database: database,

      loader: SeedLoader(),

    );


    await seeder.seed();

  }


  // ============================================================
  // DEFAULT SETTINGS
  // ============================================================

  Future<void> _createDefaultSettings() async {

    final existingSettings =
        await (
          database.select(
            database.settings,
          )..limit(1)
        ).getSingleOrNull();


    if (existingSettings != null) {
      return;
    }


    await database.into(
      database.settings,
    ).insert(
      SettingsCompanion.insert(),
    );

  }

}