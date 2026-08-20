import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../services/analytics_service.dart';

/// Tracks whether anonymous analytics and crash reporting are enabled.
/// Opt-out model: enabled by default; users can disable it in Settings.
class AnalyticsConsentNotifier extends StateNotifier<bool> {
  static const _enabledKey = 'analytics_enabled';

  AnalyticsConsentNotifier() : super(true) {
    _loadEnabled();
  }

  Future<void> _loadEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getBool(_enabledKey);
    if (stored != null) {
      state = stored;
    }
  }

  Future<void> setEnabled(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, value);
    state = value;
    await AnalyticsService.setEnabled(value);
  }
}

final analyticsConsentProvider = StateNotifierProvider<
  AnalyticsConsentNotifier,
  bool
>((ref) {
  return AnalyticsConsentNotifier();
});