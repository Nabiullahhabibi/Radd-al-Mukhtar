import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/settings/application/settings_controller.dart';
import '../../features/settings/presentation/providers/settings_provider.dart';

/// Converts the persisted settings theme value into Flutter's ThemeMode.
///
/// Database values:
/// - system
/// - light
/// - dark
final themeModeProvider =
    Provider<ThemeMode>((ref) {
  return ref.watch(settingsThemeModeProvider);
});


ThemeMode _themeModeFromString(String value) {
  switch (value) {
    case 'light':
      return ThemeMode.light;

    case 'dark':
      return ThemeMode.dark;

    case 'system':
    default:
      return ThemeMode.system;
  }
}