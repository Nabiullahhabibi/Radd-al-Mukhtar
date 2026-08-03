import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app.dart';

/// Application bootstrap.
///
/// All startup initialization belongs here.
///
/// Examples:
/// - Database initialization
/// - Shared preferences
/// - Logging
/// - Dependency injection
/// - Error handling
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
  };

  runZonedGuarded(
    () {
      runApp(
        const ProviderScope(
          child: RaddAlMukhtarApp(),
        ),
      );
    },
    (error, stackTrace) {
      debugPrint('Unhandled Exception: $error');
      debugPrintStack(stackTrace: stackTrace);
    },
  );
}