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

final readerFontSizeProvider = Provider<double>((ref) {
  final settingsAsync =
      ref.watch(settingsControllerProvider);

  return settingsAsync.valueOrNull?.readerFontSize ?? 18.0;
});