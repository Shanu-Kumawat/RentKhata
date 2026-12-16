/// Theme settings provider.
///
/// Manages app theme mode (System / Light / Dark) and color palette
/// (Monochrome Ink / Deep Teal / Warm Khata). Persisted via SharedPreferences.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:rent_khata/core/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Available app brightness modes.
///
/// Persisted by index (0 = system, 1 = light, 2 = dark).
/// Legacy index 3 (removed Classic Gold) maps gracefully to [AppTheme.dark].
enum AppTheme {
  /// System default - follows device setting
  system,

  /// Light theme
  light,

  /// Dark theme
  dark,
}

extension AppThemeExtension on AppTheme {
  /// Display name for the theme mode.
  String get displayName => switch (this) {
    AppTheme.system => 'System',
    AppTheme.light => 'Light',
    AppTheme.dark => 'Dark',
  };

  /// Subtitle description.
  String get subtitle => switch (this) {
    AppTheme.system => 'Follow device settings',
    AppTheme.light => 'Crisp daytime palette',
    AppTheme.dark => 'Low-glare dark palette',
  };

  /// Icon for the theme mode.
  IconData get icon => switch (this) {
    AppTheme.system => PhosphorIcons.gear,
    AppTheme.light => PhosphorIcons.sun,
    AppTheme.dark => PhosphorIcons.moon,
  };

  /// Whether this forces dark mode.
  bool get isDark => this == AppTheme.dark;
}

extension AppColorPaletteExtension on AppColorPalette {
  /// Display name for the color palette.
  String get displayName => switch (this) {
    AppColorPalette.ink => 'Monochrome Ink',
    AppColorPalette.teal => 'Deep Teal',
    AppColorPalette.khata => 'Warm Khata',
  };

  /// Subtitle description for the color palette.
  String get subtitle => switch (this) {
    AppColorPalette.ink => 'Charcoal ink & warm paper, status colors lead',
    AppColorPalette.teal => 'Calm petrol teal on neutral stone',
    AppColorPalette.khata => 'Heritage forest green on warm ledger paper',
  };

  /// Light palette preview instance.
  AppPalette get lightPalette =>
      AppColors.resolvePalette(this, Brightness.light);

  /// Dark palette preview instance.
  AppPalette get darkPalette => AppColors.resolvePalette(this, Brightness.dark);
}

/// Keys for SharedPreferences storage.
class _PrefsKeys {
  static const appTheme = 'app_theme';
  static const appColorPalette = 'app_color_palette';
}

/// Theme brightness mode notifier that persists preferences.
class ThemeSettingsNotifier extends Notifier<AppTheme> {
  /// Bumped on every user selection; the async prefs load only applies its
  /// result if no selection happened meanwhile (otherwise a slow load
  /// would clobber the user's choice with the stale persisted value).
  int _selectionGeneration = 0;

  @override
  AppTheme build() {
    _loadFromPrefs();
    return AppTheme.system;
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_PrefsKeys.appTheme);
    final generationAtStart = _selectionGeneration;
    if (themeIndex != null && _selectionGeneration == generationAtStart) {
      if (themeIndex >= 0 && themeIndex < AppTheme.values.length) {
        state = AppTheme.values[themeIndex];
      } else if (themeIndex == 3) {
        // Legacy Classic Gold users stay on Dark mode rather than flashing Light.
        state = AppTheme.dark;
      }
    }
  }

  /// Set the app theme mode and persist.
  Future<void> setTheme(AppTheme theme) async {
    _selectionGeneration++;
    state = theme;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_PrefsKeys.appTheme, theme.index);
  }
}

/// Color palette notifier that persists the active visual palette.
class ColorPaletteNotifier extends Notifier<AppColorPalette> {
  int _selectionGeneration = 0;

  @override
  AppColorPalette build() {
    _loadFromPrefs();
    return AppColorPalette.ink;
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final savedName = prefs.getString(_PrefsKeys.appColorPalette);
    final generationAtStart = _selectionGeneration;
    if (savedName != null && _selectionGeneration == generationAtStart) {
      final match = AppColorPalette.values.where((p) => p.name == savedName);
      if (match.isNotEmpty) {
        state = match.first;
      }
    }
  }

  /// Set the color palette and persist.
  Future<void> setPalette(AppColorPalette palette) async {
    _selectionGeneration++;
    state = palette;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_PrefsKeys.appColorPalette, palette.name);
  }
}

/// Global theme brightness mode provider.
final themeSettingsProvider = NotifierProvider<ThemeSettingsNotifier, AppTheme>(
  ThemeSettingsNotifier.new,
);

/// Global color palette provider.
final colorPaletteProvider =
    NotifierProvider<ColorPaletteNotifier, AppColorPalette>(
  ColorPaletteNotifier.new,
);
