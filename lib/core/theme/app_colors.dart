/// Centralized color palettes and theme-aware color system for RentKhata.
library;

import 'package:flutter/material.dart';

/// Available visual color palettes (each provides a Light and Dark pair).
enum AppColorPalette {
  /// Monochrome Ink — timeless charcoal & warm off-white, status colors lead
  ink,

  /// Deep Teal — calm modern fintech petrol teal on neutral stone
  teal,

  /// Warm Khata — heritage forest green on warm ledger paper / obsidian
  khata,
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
// 1. Monochrome Ink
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

// ─────────────────────────────────────────────────────────────────────────────
// 2. Deep Teal
// ─────────────────────────────────────────────────────────────────────────────

class TealLightPalette implements AppPalette {
  const TealLightPalette();

  @override
  Color get heading => const Color(0xFF141919);

  @override
  Color get primary => const Color(0xFF0F766E);

  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFFFFFFFF);

  @override
  Color get secondary => const Color(0xFFEEF5F4);

  @override
  Color get border => const Color(0xFFE2E8E7);

  @override
  Color get bodyText => const Color(0xFF52605E);

  @override
  Color get background => const Color(0xFFF7F9F8);
}

class TealDarkPalette implements AppPalette {
  const TealDarkPalette();

  @override
  Color get heading => const Color(0xFFF2F6F5);

  @override
  Color get primary => const Color(0xFF2DD4BF);

  @override
  Color get onPrimary => const Color(0xFF042F2E);

  @override
  Color get surface => const Color(0xFF181C1C);

  @override
  Color get secondary => const Color(0xFF1F2827);

  @override
  Color get border => const Color(0xFF27302F);

  @override
  Color get bodyText => const Color(0xFF98A6A4);

  @override
  Color get background => const Color(0xFF101313);
}

// ─────────────────────────────────────────────────────────────────────────────
// 3. Warm Khata
// ─────────────────────────────────────────────────────────────────────────────

class KhataLightPalette implements AppPalette {
  const KhataLightPalette();

  @override
  Color get heading => const Color(0xFF1C1917);

  @override
  Color get primary => const Color(0xFF1B4332);

  @override
  Color get onPrimary => const Color(0xFFFFFFFF);

  @override
  Color get surface => const Color(0xFFFFFFFF);

  @override
  Color get secondary => const Color(0xFFF1F3EE);

  @override
  Color get border => const Color(0xFFE6E4DD);

  @override
  Color get bodyText => const Color(0xFF57534E);

  @override
  Color get background => const Color(0xFFFAF9F6);
}

class KhataDarkPalette implements AppPalette {
  const KhataDarkPalette();

  @override
  Color get heading => const Color(0xFFF5F5F4);

  @override
  Color get primary => const Color(0xFF52B788);

  @override
  Color get onPrimary => const Color(0xFF091C13);

  @override
  Color get surface => const Color(0xFF1C1B19);

  @override
  Color get secondary => const Color(0xFF242622);

  @override
  Color get border => const Color(0xFF2E2C28);

  @override
  Color get bodyText => const Color(0xFFA8A29E);

  @override
  Color get background => const Color(0xFF121110);
}

/// Central access point for color tokens and theme-aware status getters.
class AppColors {
  AppColors._();

  static const AppPalette inkLight = InkLightPalette();
  static const AppPalette inkDark = InkDarkPalette();
  static const AppPalette tealLight = TealLightPalette();
  static const AppPalette tealDark = TealDarkPalette();
  static const AppPalette khataLight = KhataLightPalette();
  static const AppPalette khataDark = KhataDarkPalette();

  /// Default light/dark palettes.
  static const AppPalette light = inkLight;
  static const AppPalette dark = inkDark;

  /// Resolves the concrete [AppPalette] for a palette preset and brightness.
  static AppPalette resolvePalette(
    AppColorPalette preset,
    Brightness brightness,
  ) {
    final isDark = brightness == Brightness.dark;
    return switch (preset) {
      AppColorPalette.ink => isDark ? inkDark : inkLight,
      AppColorPalette.teal => isDark ? tealDark : tealLight,
      AppColorPalette.khata => isDark ? khataDark : khataLight,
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
    if (primary == tealLight.primary || primary == tealDark.primary) {
      return isDark ? tealDark : tealLight;
    }
    if (primary == khataLight.primary || primary == khataDark.primary) {
      return isDark ? khataDark : khataLight;
    }
    return isDark ? inkDark : inkLight;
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

