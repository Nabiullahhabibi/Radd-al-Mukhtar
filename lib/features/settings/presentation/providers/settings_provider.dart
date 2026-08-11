import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../application/settings_controller.dart';

final settingsControllerProvider =
    AsyncNotifierProvider<SettingsController, SettingsState>(
  SettingsController.new,
);

final settingsProvider =
    Provider<AsyncValue<SettingsState>>((ref) {
  return ref.watch(settingsControllerProvider);
});