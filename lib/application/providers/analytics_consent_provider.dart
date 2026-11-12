import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/analytics_service.dart';

/// Tracks whether anonymous analytics and crash reporting are enabled.
/// Opt-out model: enabled by default; users can disable it in Settings.
class AnalyticsConsentNotifier extends Notifier<bool> {
  static const _enabledKey = 'analytics_enabled';

  /// Bumped on every user selection; the async prefs load only applies its
  /// result if no selection happened meanwhile.
  int _selectionGeneration = 0;

  @override
  bool build() {
    _loadEnabled();
    return true;
  }

  Future<void> _loadEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getBool(_enabledKey);
    final generationAtStart = _selectionGeneration;
    if (stored != null && _selectionGeneration == generationAtStart) {
      state = stored;
    }
  }

  Future<void> setEnabled(bool value) async {
    _selectionGeneration++;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, value);
    state = value;
    await AnalyticsService.setEnabled(value);
  }
}

final analyticsConsentProvider =
    NotifierProvider<AnalyticsConsentNotifier, bool>(
  AnalyticsConsentNotifier.new,
);
