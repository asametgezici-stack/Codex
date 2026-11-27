import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persisted theme mode - Codex is exclusively permanent Dark Mode.
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    return ThemeMode.dark;
  }

  Future<void> setMode(ThemeMode mode) async {
    state = ThemeMode.dark;
  }

  Future<void> cycle() async {
    state = ThemeMode.dark;
  }

  Future<void> toggleLightDark() async {
    state = ThemeMode.dark;
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

/// Resolves the *effective* dark-mode flag. Always returns true for permanent dark mode.
bool isDarkResolved(ThemeMode mode, Brightness platformBrightness) {
  return true;
}
