/// Theme settings provider.
///
/// Manages app theme preferences with a single unified theme selector.
/// Persisted via SharedPreferences.
library;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:rent_khata/core/theme/app_colors.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Available app themes.
enum AppTheme {
  /// System default - follows device setting
  system,

  /// Light theme - clean, professional
  light,

  /// Midnight Blue - modern dark with blue accents
  midnightBlue,

  /// Classic Gold - elegant dark with warm gold tones
  classicGold,
}

extension AppThemeExtension on AppTheme {
  /// Display name for the theme.
  String get displayName => switch (this) {
    AppTheme.system => 'System Default',
    AppTheme.light => 'Light',
    AppTheme.midnightBlue => 'Midnight Blue',
    AppTheme.classicGold => 'Classic Gold',
  };

  /// Subtitle description.
  String get subtitle => switch (this) {
    AppTheme.system => 'Follow device settings',
    AppTheme.light => 'Clean and professional',
    AppTheme.midnightBlue => 'Modern dark with blue accents',
    AppTheme.classicGold => 'Elegant dark with warm tones',
  };

  /// Icon for the theme.
  IconData get icon => switch (this) {
    AppTheme.system => PhosphorIcons.gear,
    AppTheme.light => PhosphorIcons.sun,
    AppTheme.midnightBlue => PhosphorIcons.moon,
    AppTheme.classicGold => PhosphorIcons.sparkle,
  };

  /// Preview color for the theme linked dynamically to AppColors palette tokens.
  Color get previewColor => switch (this) {
    AppTheme.system => Colors.grey,
    AppTheme.light => AppColors.light.primary,
    AppTheme.midnightBlue => AppColors.dark.primary,
    AppTheme.classicGold => AppColors.darkGold.primary,
  };

  /// Whether this is a dark theme.
  bool get isDark =>
      this == AppTheme.midnightBlue || this == AppTheme.classicGold;
}

/// Keys for SharedPreferences storage.
class _PrefsKeys {
  static const appTheme = 'app_theme';
}

/// Theme settings notifier that persists preferences.
class ThemeSettingsNotifier extends Notifier<AppTheme> {
  /// Bumped on every user selection; the async prefs load only applies its
  /// result if no selection happened meanwhile (otherwise a slow load
  /// would clobber the user's choice with the stale persisted value).
  int _selectionGeneration = 0;

  @override
  AppTheme build() {
    // Load saved settings asynchronously
    _loadFromPrefs();
    return AppTheme.system;
  }

  Future<void> _loadFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final themeIndex = prefs.getInt(_PrefsKeys.appTheme);
    final generationAtStart = _selectionGeneration;
    if (themeIndex != null &&
        themeIndex < AppTheme.values.length &&
        _selectionGeneration == generationAtStart) {
      state = AppTheme.values[themeIndex];
    }
  }

  /// Set the app theme and persist.
  Future<void> setTheme(AppTheme theme) async {
    _selectionGeneration++;
    state = theme;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_PrefsKeys.appTheme, theme.index);
  }
}

/// Global theme settings provider.
final themeSettingsProvider = NotifierProvider<ThemeSettingsNotifier, AppTheme>(
  ThemeSettingsNotifier.new,
);
