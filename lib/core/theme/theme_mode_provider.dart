import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Provides and manages the application theme mode.
///
/// Supported modes:
/// - System
/// - Light
/// - Dark
///
/// Persistence will be added later using local storage.
final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

/// Controls the current application theme mode.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    return ThemeMode.system;
  }

  /// Change application theme.
  void setThemeMode(ThemeMode mode) {
    state = mode;
  }

  /// Switch between light and dark mode.
  void toggleTheme() {
    state = state == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
  }

  /// Use system device theme.
  void useSystemTheme() {
    state = ThemeMode.system;
  }

  /// Set light theme.
  void useLightTheme() {
    state = ThemeMode.light;
  }

  /// Set dark theme.
  void useDarkTheme() {
    state = ThemeMode.dark;
  }
}