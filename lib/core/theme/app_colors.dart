/// Centralized color palettes and theme-aware color system for RentKhata.
library;

import 'package:flutter/material.dart';

/// Semantic contract for app color palettes.
abstract class AppPalette {
  /// Headings, titles, high-emphasis text
  Color get heading;

  /// Primary brand actions and CTAs
  Color get primary;

  /// Secondary containers and elevated surfaces
  Color get secondary;

  /// Borders, outlines, and dividers
  Color get border;

  /// Secondary body text, subtitles, and labels
  Color get bodyText;

  /// Scaffold background
  Color get background;
}

/// Clean light theme palette with high-contrast royal blue brand accents.
class LightPalette implements AppPalette {
  const LightPalette();

  @override
  Color get heading => const Color(0xFF0F172A); // Slate 900

  @override
  Color get primary => const Color(0xFF2563EB); // Royal Brand Blue (4.6:1 WCAG AA)

  @override
  Color get secondary => const Color(0xFFEFF6FF); // Soft Sky tint

  @override
  Color get border => const Color(0xFFE2E8F0); // Slate 200 Hairline

  @override
  Color get bodyText => const Color(0xFF64748B); // Slate 500

  @override
  Color get background => const Color(0xFFFFFFFF);
}

/// Modern dark palette with luminous blue brand accents.
class DarkBluePalette implements AppPalette {
  const DarkBluePalette();

  @override
  Color get heading => const Color(0xFFFFFFFF);

  @override
  Color get primary => const Color(0xFF3580FF); // Luminous Brand Blue

  @override
  Color get secondary => const Color(0xFF131827); // Dark Slate Container

  @override
  Color get border => const Color(0xFF1E293B); // Slate 800 Hairline

  @override
  Color get bodyText => const Color(0xFF94A3B8); // Slate 400

  @override
  Color get background => const Color(0xFF0A0C16);
}

/// Luxury dark palette with champagne gold on warm obsidian stone.
class DarkGoldPalette implements AppPalette {
  const DarkGoldPalette();

  @override
  Color get heading => const Color(0xFFFAFAF9); // Warm Ivory White

  @override
  Color get primary => const Color(0xFFE5B869); // Radiant Champagne Gold

  @override
  Color get secondary => const Color(0xFF1C1917); // Warm Stone 900 Container

  @override
  Color get border => const Color(0xFF292524); // Warm Stone 800 Hairline

  @override
  Color get bodyText => const Color(0xFFA8A29E); // Warm Stone 400

  @override
  Color get background => const Color(0xFF0C0A09); // Warm Obsidian Stone 950
}

/// Central access point for color tokens and theme-aware status getters.
class AppColors {
  AppColors._();

  static const AppPalette light = LightPalette();
  static const AppPalette dark = DarkBluePalette();
  static const AppPalette darkGold = DarkGoldPalette();

  // ─────────────────────────────────────────────────────────────────────────
  // Theme-Aware Token Getters
  // ─────────────────────────────────────────────────────────────────────────

  /// Current active palette based on brightness and primary accent.
  static AppPalette paletteOf(BuildContext context) {
    final theme = Theme.of(context);
    if (theme.brightness != Brightness.dark) return light;
    if (theme.colorScheme.primary == darkGold.primary) return darkGold;
    return dark;
  }

  /// Primary brand accent color.
  static Color primaryOf(BuildContext context) =>
      Theme.of(context).colorScheme.primary;

  /// Secondary container color.
  static Color secondaryOf(BuildContext context) =>
      Theme.of(context).colorScheme.secondary;

  /// Surface background color.
  static Color surfaceOf(BuildContext context) =>
      Theme.of(context).colorScheme.surface;

  /// Primary high-contrast text color (headings, titles).
  static Color onSurfaceOf(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface;

  /// Secondary muted text color (subtitles, body, captions).
  static Color onSurfaceVariantOf(BuildContext context) =>
      Theme.of(context).colorScheme.onSurfaceVariant;

  /// Hairline outline and border color.
  static Color outlineOf(BuildContext context) =>
      Theme.of(context).colorScheme.outline;

  // ─────────────────────────────────────────────────────────────────────────
  // Theme-Aware Dynamic Status Engine
  // ─────────────────────────────────────────────────────────────────────────

  static bool _isGold(BuildContext context) =>
      Theme.of(context).colorScheme.primary == darkGold.primary;

  /// Error foreground (Crimson in Light, Coral in Dark, Rose in Gold).
  static Color errorOf(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) {
      return const Color(0xFFB91C1C);
    }
    return _isGold(context)
        ? const Color(0xFFFB7185)
        : const Color(0xFFF87171);
  }

  /// Error background tint container.
  static Color errorContainerOf(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) {
      return const Color(0xFFFEF2F2);
    }
    return _isGold(context)
        ? const Color(0xFF291216)
        : const Color(0xFF271317);
  }

  /// Success foreground (Emerald in Light, Mint in Dark, Sage in Gold).
  static Color successOf(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) {
      return const Color(0xFF15803D);
    }
    return _isGold(context)
        ? const Color(0xFF34D399)
        : const Color(0xFF4ADE80);
  }

  /// Success background tint container.
  static Color successContainerOf(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) {
      return const Color(0xFFF0FDF4);
    }
    return _isGold(context)
        ? const Color(0xFF10241A)
        : const Color(0xFF0E2419);
  }

  /// Warning foreground (Ochre in Light, Honey Amber in Dark/Gold).
  static Color warningOf(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) {
      return const Color(0xFFB45309);
    }
    return const Color(0xFFFBBF24);
  }

  /// Warning background tint container.
  static Color warningContainerOf(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) {
      return const Color(0xFFFFFBEB);
    }
    return _isGold(context)
        ? const Color(0xFF281E0C)
        : const Color(0xFF261D0F);
  }

  /// Info foreground (Royal Blue in Light, Sky Blue in Dark, Gold in Gold).
  static Color infoOf(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) {
      return const Color(0xFF1D4ED8);
    }
    return _isGold(context)
        ? const Color(0xFFE5B869)
        : const Color(0xFF60A5FA);
  }

  /// Info background tint container.
  static Color infoContainerOf(BuildContext context) {
    if (Theme.of(context).brightness != Brightness.dark) {
      return const Color(0xFFEFF6FF);
    }
    return _isGold(context)
        ? const Color(0xFF251E11)
        : const Color(0xFF0F1E36);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Deprecated Legacy Constants (Maintained for Backward Compatibility)
  // ─────────────────────────────────────────────────────────────────────────

  @Deprecated('Use AppColors.primaryOf(context) or context.primaryColor instead')
  static const Color primary = Color(0xFF2563EB);

  @Deprecated('Use AppColors.primaryOf(context) instead')
  static const Color primaryLight = Color(0xFF3580FF);

  @Deprecated('Use AppColors.primaryOf(context) instead')
  static const Color primaryDark = Color(0xFF1D4ED8);

  @Deprecated('Use AppColors.secondaryOf(context) instead')
  static const Color secondary = Color(0xFF10B981);

  @Deprecated('Use AppColors.secondaryOf(context) instead')
  static const Color secondaryLight = Color(0xFF34D399);

  @Deprecated('Use AppColors.secondaryOf(context) instead')
  static const Color secondaryDark = Color(0xFF059669);

  @Deprecated('Use AppColors.surfaceOf(context) instead')
  static const Color surface = Color(0xFFFFFFFF);

  @Deprecated('Use AppColors.secondaryOf(context) instead')
  static const Color surfaceVariant = Color(0xFFEFF6FF);

  @Deprecated('Use AppColors.onSurfaceOf(context) or context.headingColor instead')
  static const Color onSurface = Color(0xFF0F172A);

  @Deprecated('Use AppColors.onSurfaceVariantOf(context) or context.textMuted instead')
  static const Color onSurfaceVariant = Color(0xFF64748B);

  @Deprecated('Use AppColors.surfaceOf(context) instead')
  static const Color background = Color(0xFFFFFFFF);

  @Deprecated('Use AppColors.surfaceOf(context) instead')
  static const Color surfaceDark = Color(0xFF131827);

  @Deprecated('Use AppColors.outlineOf(context) instead')
  static const Color surfaceVariantDark = Color(0xFF1E293B);

  @Deprecated('Use AppColors.surfaceOf(context) instead')
  static const Color backgroundDark = Color(0xFF0A0C16);

  @Deprecated('Use AppColors.successOf(context) or context.successColor instead')
  static const Color success = Color(0xFF15803D);

  @Deprecated('Use AppColors.warningOf(context) or context.warningColor instead')
  static const Color warning = Color(0xFFB45309);

  @Deprecated('Use AppColors.errorOf(context) or context.errorColor instead')
  static const Color error = Color(0xFFB91C1C);

  @Deprecated('Use AppColors.infoOf(context) or context.infoColor instead')
  static const Color info = Color(0xFF1D4ED8);

  @Deprecated('Use AppColors.successOf(context) instead')
  static const Color successText = Color(0xFF15803D);

  @Deprecated('Use AppColors.warningOf(context) instead')
  static const Color warningText = Color(0xFFB45309);

  @Deprecated('Use AppColors.errorOf(context) instead')
  static const Color errorText = Color(0xFFB91C1C);

  @Deprecated('Use AppColors.successOf(context) instead')
  static const Color moneyReceived = Color(0xFF15803D);

  @Deprecated('Use AppColors.warningOf(context) instead')
  static const Color moneyPending = Color(0xFFB45309);

  @Deprecated('Use AppColors.errorOf(context) instead')
  static const Color moneyOverdue = Color(0xFFB91C1C);
}

/// Ergonomic BuildContext extension for effortless theme-aware color access.
extension AppColorsContextExtension on BuildContext {
  /// Active palette instance
  AppPalette get palette => AppColors.paletteOf(this);

  /// Primary brand color
  Color get primaryColor => AppColors.primaryOf(this);

  /// Card / container surface background
  Color get surfaceColor => AppColors.surfaceOf(this);

  /// High-contrast heading and title text color
  Color get headingColor => AppColors.onSurfaceOf(this);

  /// Muted secondary text color (subtitles, body, helper)
  Color get textMuted => AppColors.onSurfaceVariantOf(this);

  /// Hairline border and divider color
  Color get outlineBorder => AppColors.outlineOf(this);

  /// Dynamic error / overdue status color
  Color get errorColor => AppColors.errorOf(this);

  /// Dynamic error container background
  Color get errorContainer => AppColors.errorContainerOf(this);

  /// Dynamic success / paid status color
  Color get successColor => AppColors.successOf(this);

  /// Dynamic success container background
  Color get successContainer => AppColors.successContainerOf(this);

  /// Dynamic warning / due soon status color
  Color get warningColor => AppColors.warningOf(this);

  /// Dynamic warning container background
  Color get warningContainer => AppColors.warningContainerOf(this);

  /// Dynamic info status color
  Color get infoColor => AppColors.infoOf(this);

  /// Dynamic info container background
  Color get infoContainer => AppColors.infoContainerOf(this);
}

