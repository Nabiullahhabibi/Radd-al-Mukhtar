// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import 'app.dart';

// Future<void> bootstrap() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   FlutterError.onError = (details) {
//     FlutterError.presentError(details);
//   };

//   runZonedGuarded(
//     () {
//       runApp(
//         const ProviderScope(
//           child: RaddAlMukhtarApp(),
//         ),
//       );
//     },
//     (error, stackTrace) {
//       debugPrint('Unhandled Exception: $error');
//       debugPrintStack(stackTrace: stackTrace);
//     },
//   );
// }



import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:radd_al_mukhtar/app/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../providers/shared_preferences_provider.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlutterError.onError = (details) {
    FlutterError.presentError(details);
  };

  final sharedPreferences =
      await SharedPreferences.getInstance();

  runZonedGuarded(
    () {
      runApp(
        ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(
              sharedPreferences,
            ),
          ],
          child: const RaddAlMukhtarApp(),
        ),
      );
    },
    (error, stackTrace) {
      debugPrint(
        'Unhandled Exception: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    },
  );
}