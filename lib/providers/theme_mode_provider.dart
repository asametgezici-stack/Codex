import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persisted theme mode supporting [ThemeMode.system], [ThemeMode.light]
/// ("Warm Editorial"), and [ThemeMode.dark] ("Midnight Paper").
class ThemeModeNotifier extends Notifier<ThemeMode> {
  static const String _prefsKey = 'codex_theme_mode';
  static ThemeMode initialMode = ThemeMode.system;

  /// Preloads persisted [ThemeMode] before `runApp()` to eliminate launch theme flash.
  static Future<void> preload() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_prefsKey);
      if (saved != null) {
        initialMode = _decode(saved);
      }
    } catch (_) {
      // Ignore SharedPreferences errors safely
    }
  }

  @override
  ThemeMode build() {
    _hydrateFromPrefs();
    return initialMode;
  }

  Future<void> _hydrateFromPrefs() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_prefsKey);
      if (saved != null) {
        final decoded = _decode(saved);
        initialMode = decoded;
        if (state != decoded) {
          state = decoded;
        }
      }
    } catch (_) {
      // Ignore SharedPreferences errors safely
    }
  }

  Future<void> setMode(ThemeMode mode) async {
    initialMode = mode;
    state = mode;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, _encode(mode));
    } catch (_) {}
  }

  Future<void> cycle() async {
    final next = switch (state) {
      ThemeMode.system => ThemeMode.light,
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.system,
    };
    await setMode(next);
  }

  Future<void> toggleLightDark() async {
    final brightness =
        WidgetsBinding.instance.platformDispatcher.platformBrightness;
    final currentlyDark = isDarkResolved(state, brightness);
    await setMode(currentlyDark ? ThemeMode.light : ThemeMode.dark);
  }

  static String _encode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
  }

  static ThemeMode _decode(String value) {
    return switch (value) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }
}

final themeModeProvider =
    NotifierProvider<ThemeModeNotifier, ThemeMode>(ThemeModeNotifier.new);

/// Resolves the effective dark-mode boolean taking [ThemeMode.system] into account.
bool isDarkResolved(ThemeMode mode, Brightness platformBrightness) {
  return switch (mode) {
    ThemeMode.dark => true,
    ThemeMode.light => false,
    ThemeMode.system => platformBrightness == Brightness.dark,
  };
}
