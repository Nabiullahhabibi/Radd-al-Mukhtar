import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:radd_al_mukhtar/providers/shared_preferences_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsState {
  final ThemeMode themeMode;
  final double readerFontSize;

  const SettingsState({
    required this.themeMode,
    required this.readerFontSize,
  });

  factory SettingsState.defaults() {
    return const SettingsState(
      themeMode: ThemeMode.system,
      readerFontSize: 18.0,
    );
  }

  SettingsState copyWith({
    ThemeMode? themeMode,
    double? readerFontSize,
  }) {
    return SettingsState(
      themeMode: themeMode ?? this.themeMode,
      readerFontSize: readerFontSize ?? this.readerFontSize,
    );
  }
}

class SettingsController extends AsyncNotifier<SettingsState> {
  late SharedPreferences _preferences;

  static const String _themeModeKey = 'theme_mode';
  static const String _readerFontSizeKey = 'reader_font_size';

  @override
  Future<SettingsState> build() async {
    _preferences = ref.watch(sharedPreferencesProvider);

    return _loadSettings();
  }

  // ===========================================================================
  // Load
  // ===========================================================================

  SettingsState _loadSettings() {
    final themeModeValue =
        _preferences.getString(_themeModeKey);

    final readerFontSize =
        _preferences.getDouble(_readerFontSizeKey);

    return SettingsState(
      themeMode: _themeModeFromString(themeModeValue),
      readerFontSize: readerFontSize ?? 18.0,
    );
  }

  // ===========================================================================
  // Theme
  // ===========================================================================

  Future<void> setThemeMode(ThemeMode mode) async {
    final current = state.valueOrNull ??
        SettingsState.defaults();

    state = AsyncData(
      current.copyWith(
        themeMode: mode,
      ),
    );

    await _preferences.setString(
      _themeModeKey,
      mode.name,
    );
  }

  // ===========================================================================
  // Reader Font Size
  // ===========================================================================

  Future<void> setReaderFontSize(double size) async {
    final current = state.valueOrNull ??
        SettingsState.defaults();

    state = AsyncData(
      current.copyWith(
        readerFontSize: size,
      ),
    );

    await _preferences.setDouble(
      _readerFontSizeKey,
      size,
    );
  }

  // ===========================================================================
  // Reset
  // ===========================================================================

  Future<void> resetSettings() async {
    await _preferences.remove(_themeModeKey);
    await _preferences.remove(_readerFontSizeKey);

    state = const AsyncData(
      SettingsState(
        themeMode: ThemeMode.system,
        readerFontSize: 18.0,
      ),
    );
  }

  // ===========================================================================
  // Helpers
  // ===========================================================================

  ThemeMode _themeModeFromString(String? value) {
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
}