import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocaleNotifier extends Notifier<Locale> {
  static const _localeKey = 'app_locale';

  /// Bumped on every user selection; the async prefs load only applies its
  /// result if no selection happened meanwhile.
  int _selectionGeneration = 0;

  @override
  Locale build() {
    _loadLocale();
    return const Locale('en');
  }

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final localeCode = prefs.getString(_localeKey);
    final generationAtStart = _selectionGeneration;
    if (localeCode != null &&
        localeCode.isNotEmpty &&
        _selectionGeneration == generationAtStart) {
      state = Locale(localeCode);
    }
  }

  Future<bool> hasUserSelectedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(_localeKey);
  }

  Future<void> setLocale(Locale newLocale) async {
    _selectionGeneration++;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_localeKey, newLocale.languageCode);
    state = newLocale;
  }
}

final localeNotifierProvider = NotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);
