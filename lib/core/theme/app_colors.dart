/// Centralized color palettes and theme-aware color system for RentKhata.
library;

import 'package:flutter/material.dart';

/// Available visual color palettes (each provides a Light and Dark pair).
enum AppColorPalette {
  /// Brand Blue — crisp blue accent on neutral warm paper & true graphite
  blue,

  /// Monochrome Ink — timeless charcoal & warm off-white, status colors lead
  ink,
}

/// Semantic contract for app color palettes.
abstract class AppPalette {
  /// Headings, titles, high-emphasis text
  Color get heading;

  /// Primary brand actions and CTAs
  Color get primary;

  /// Foreground text/icons placed on top of [primary]
  Color get onPrimary;

  /// Elevated card / sheet / surface background
  Color get surface;

  /// Secondary containers and subtle tonal surfaces
  Color get secondary;

  /// Borders, outlines, and dividers
  Color get border;

  /// Secondary body text, subtitles, and labels
  Color get bodyText;

  /// Scaffold / page canvas background
  Color get background;
}

// ─────────────────────────────────────────────────────────────────────────────
// 1. Brand Blue (Default — matches app logo on neutral paper & graphite)
// ─────────────────────────────────────────────────────────────────────────────

class BlueLightPalette implements AppPalette {
  const BlueLightPalette();

  @override
  Color get heading => const Color(0xFF18181B);

  @override
  Color get primary => const Color(0xFF1D4ED8);

  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFFFFFFFF);

  @override
  Color get secondary => const Color(0xFFEEF2F8);

  @override
  Color get border => const Color(0xFFE4E4E7);

  @override
  Color get bodyText => const Color(0xFF52525B);

  @override
  Color get background => const Color(0xFFF7F7F5);
}

class BlueDarkPalette implements AppPalette {
  const BlueDarkPalette();

  @override
  Color get heading => const Color(0xFFF4F4F5);

  @override
  Color get primary => const Color(0xFF4D8EFF);

  @override
  Color get onPrimary => const Color(0xFF08152E);

  @override
  Color get surface => const Color(0xFF1A1A1E);

  @override
  Color get secondary => const Color(0xFF202430);

  @override
  Color get border => const Color(0xFF2C2C32);

  @override
  Color get bodyText => const Color(0xFFA1A1AA);

  @override
  Color get background => const Color(0xFF111113);
}

// ─────────────────────────────────────────────────────────────────────────────
// 2. Monochrome Ink (Optional minimalist palette)
// ─────────────────────────────────────────────────────────────────────────────

class InkLightPalette implements AppPalette {
  const InkLightPalette();

  @override
  Color get heading => const Color(0xFF18181B);

  @override
  Color get primary => const Color(0xFF18181B);

  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFFFFFFFF);

  @override
  Color get secondary => const Color(0xFFEFEFED);

  @override
  Color get border => const Color(0xFFE4E4E7);

  @override
  Color get bodyText => const Color(0xFF52525B);

  @override
  Color get background => const Color(0xFFF7F7F5);
}

class InkDarkPalette implements AppPalette {
  const InkDarkPalette();

  @override
  Color get heading => const Color(0xFFF4F4F5);

  @override
  Color get primary => const Color(0xFFF4F4F5);

  @override
  Color get onPrimary => const Color(0xFF111113);

  @override
  Color get surface => const Color(0xFF1A1A1E);

  @override
  Color get secondary => const Color(0xFF242429);

  @override
  Color get border => const Color(0xFF2C2C32);

  @override
  Color get bodyText => const Color(0xFFA1A1AA);

  @override
  Color get background => const Color(0xFF111113);
}

/// Central access point for color tokens and theme-aware status getters.
class AppColors {
  AppColors._();

  static const AppPalette blueLight = BlueLightPalette();
  static const AppPalette blueDark = BlueDarkPalette();
  static const AppPalette inkLight = InkLightPalette();
  static const AppPalette inkDark = InkDarkPalette();

  /// Default light/dark palettes.
  static const AppPalette light = blueLight;
  static const AppPalette dark = blueDark;

  /// Resolves the concrete [AppPalette] for a palette preset and brightness.
  static AppPalette resolvePalette(
    AppColorPalette preset,
    Brightness brightness,
  ) {
    final isDark = brightness == Brightness.dark;
    return switch (preset) {
      AppColorPalette.blue => isDark ? blueDark : blueLight,
      AppColorPalette.ink => isDark ? inkDark : inkLight,
    };
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Theme-Aware Token Getters
  // ─────────────────────────────────────────────────────────────────────────

  /// Current active palette based on brightness and primary accent.
  static AppPalette paletteOf(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final primary = theme.colorScheme.primary;
    if (primary == inkLight.primary || primary == inkDark.primary) {
      return isDark ? inkDark : inkLight;
    }
    return isDark ? blueDark : blueLight;
  }

  /// Primary brand accent color.
  static Color primaryOf(BuildContext context) =>
      Theme.of(context).colorScheme.primary;

  /// Foreground color rendered on top of [primaryOf].
  static Color onPrimaryOf(BuildContext context) =>
      Theme.of(context).colorScheme.onPrimary;

  /// Secondary container color.
  static Color secondaryOf(BuildContext context) =>
      Theme.of(context).colorScheme.secondary;

  /// Surface background color (cards, sheets, dialogs).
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

  /// Error foreground (Crimson in Light, Coral in Dark).
  static Color errorOf(BuildContext context) {
    return Theme.of(context).brightness != Brightness.dark
        ? const Color(0xFFB91C1C)
        : const Color(0xFFF87171);
  }

  /// Error background tint container.
  static Color errorContainerOf(BuildContext context) {
    return Theme.of(context).brightness != Brightness.dark
        ? const Color(0xFFFEF2F2)
        : const Color(0xFF2A1416);
  }

  /// Success foreground (Emerald in Light, Mint in Dark).
  static Color successOf(BuildContext context) {
    return Theme.of(context).brightness != Brightness.dark
        ? const Color(0xFF15803D)
        : const Color(0xFF4ADE80);
  }

  /// Success background tint container.
  static Color successContainerOf(BuildContext context) {
    return Theme.of(context).brightness != Brightness.dark
        ? const Color(0xFFF0FDF4)
        : const Color(0xFF11261A);
  }

  /// Warning foreground (Ochre in Light, Honey Amber in Dark).
  static Color warningOf(BuildContext context) {
    return Theme.of(context).brightness != Brightness.dark
        ? const Color(0xFFB45309)
        : const Color(0xFFFBBF24);
  }

  /// Warning background tint container.
  static Color warningContainerOf(BuildContext context) {
    return Theme.of(context).brightness != Brightness.dark
        ? const Color(0xFFFFFBEB)
        : const Color(0xFF291F0E);
  }

  /// Info foreground (Deep Sky in Light, Soft Sky in Dark).
  static Color infoOf(BuildContext context) {
    return Theme.of(context).brightness != Brightness.dark
        ? const Color(0xFF0369A1)
        : const Color(0xFF38BDF8);
  }

  /// Info background tint container.
  static Color infoContainerOf(BuildContext context) {
    return Theme.of(context).brightness != Brightness.dark
        ? const Color(0xFFF0F9FF)
        : const Color(0xFF0E2332);
  }
}

/// Ergonomic BuildContext extension for effortless theme-aware color access.
extension AppColorsContextExtension on BuildContext {
  /// Active palette instance
  AppPalette get palette => AppColors.paletteOf(this);

  /// Primary brand color
  Color get primaryColor => AppColors.primaryOf(this);

  /// Foreground color on top of primaryColor
  Color get onPrimaryColor => AppColors.onPrimaryOf(this);

  /// Card / container surface background
  Color get surfaceColor => AppColors.surfaceOf(this);

  /// Page canvas background
  Color get canvasColor => Theme.of(this).scaffoldBackgroundColor;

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

