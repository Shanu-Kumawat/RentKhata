/// App theme configuration.
///
/// Builds Material 3 themes from semantic color palettes.
/// Themes automatically switch based on system settings via [ThemeMode.system].
library;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Builds a [ThemeData] from the given [AppPalette].
///
/// This factory method creates consistent theme configurations using
/// the semantic color roles defined in each palette.
ThemeData _buildTheme(AppPalette palette, Brightness brightness) {
  final isLight = brightness == Brightness.light;
  final isGold = palette == AppColors.darkGold;

  final semanticError = isLight
      ? const Color(0xFFB91C1C)
      : (isGold ? const Color(0xFFFB7185) : const Color(0xFFF87171));

  final semanticSuccess = isLight
      ? const Color(0xFF15803D)
      : (isGold ? const Color(0xFF34D399) : const Color(0xFF4ADE80));

  final baseTextTheme = isLight
      ? ThemeData.light().textTheme
      : ThemeData.dark().textTheme;

  final textTheme = GoogleFonts.interTextTheme(baseTextTheme).copyWith(
    displayLarge: GoogleFonts.plusJakartaSans(
      color: palette.heading,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.8,
    ),
    displayMedium: GoogleFonts.plusJakartaSans(
      color: palette.heading,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.6,
    ),
    displaySmall: GoogleFonts.plusJakartaSans(
      color: palette.heading,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.5,
    ),
    headlineLarge: GoogleFonts.plusJakartaSans(
      color: palette.heading,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.4,
    ),
    headlineMedium: GoogleFonts.plusJakartaSans(
      color: palette.heading,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.3,
    ),
    headlineSmall: GoogleFonts.plusJakartaSans(
      color: palette.heading,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
    ),
    titleLarge: GoogleFonts.plusJakartaSans(
      color: palette.heading,
      fontWeight: FontWeight.w700,
      letterSpacing: -0.3,
    ),
    titleMedium: GoogleFonts.plusJakartaSans(
      color: palette.heading,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.2,
    ),
    titleSmall: GoogleFonts.plusJakartaSans(
      color: palette.heading,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: GoogleFonts.inter(color: palette.bodyText),
    bodyMedium: GoogleFonts.inter(color: palette.bodyText),
    bodySmall: GoogleFonts.inter(color: palette.bodyText),
    labelLarge: GoogleFonts.inter(color: palette.bodyText, fontWeight: FontWeight.w600),
    labelMedium: GoogleFonts.inter(color: palette.bodyText, fontWeight: FontWeight.w500),
    labelSmall: GoogleFonts.inter(color: palette.bodyText, fontWeight: FontWeight.w500),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: ColorScheme(
      brightness: brightness,
      primary: palette.primary,
      onPrimary: isLight ? Colors.white : palette.heading,
      secondary: palette.secondary,
      onSecondary: palette.heading,
      tertiary: semanticSuccess,
      onTertiary: Colors.white,
      surface: palette.background,
      onSurface: palette.heading,
      onSurfaceVariant: palette.bodyText,
      surfaceContainerHighest: palette.secondary,
      surfaceContainer: palette.background,
      surfaceContainerHigh: palette.background,
      surfaceContainerLow: palette.background,
      surfaceContainerLowest: palette.background,
      outline: palette.border,
      outlineVariant: palette.border,
      error: semanticError,
      onError: Colors.white,
    ),

    scaffoldBackgroundColor: palette.background,
    primaryColor: palette.primary,
    dividerColor: palette.border,
    textTheme: textTheme,

    appBarTheme: AppBarTheme(
      centerTitle: false,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: palette.background,
      foregroundColor: palette.heading,
      surfaceTintColor: Colors.transparent,
      titleTextStyle: GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: palette.heading,
      ),
    ),

    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: palette.border),
      ),
      color: palette.background,
      surfaceTintColor: Colors.transparent,
    ),

    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: palette.primary,
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),

    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: palette.primary,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: BorderSide(color: palette.border),
        textStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: palette.primary,
        textStyle: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),

    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: palette.background,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: palette.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: palette.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: palette.primary, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: semanticError),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: semanticError, width: 2),
      ),
      labelStyle: GoogleFonts.inter(color: palette.bodyText),
      hintStyle: GoogleFonts.inter(color: palette.bodyText),
      errorStyle: GoogleFonts.inter(color: semanticError),
    ),

    // Floating action button theme
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: palette.primary,
      foregroundColor: Colors.white,
      elevation: 4,
    ),

    // Bottom navigation bar theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: palette.background,
      selectedItemColor: palette.primary,
      unselectedItemColor: palette.bodyText,
      type: BottomNavigationBarType.fixed,
      elevation: 0,
    ),

    // Navigation bar theme (Material 3)
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: palette.background,
      indicatorColor: palette.primary.withAlpha(30),
      surfaceTintColor: Colors.transparent,
      labelTextStyle: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return GoogleFonts.inter(
            color: palette.primary,
            fontWeight: FontWeight.w600,
            fontSize: 12,
          );
        }
        return GoogleFonts.inter(
          color: palette.bodyText,
          fontWeight: FontWeight.w500,
          fontSize: 12,
        );
      }),
      iconTheme: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return IconThemeData(color: palette.primary);
        }
        return IconThemeData(color: palette.bodyText);
      }),
    ),

    // Divider theme
    dividerTheme: DividerThemeData(color: palette.border, thickness: 1),

    // Dialog theme
    dialogTheme: DialogThemeData(
      backgroundColor: palette.background,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    // Bottom sheet theme
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: palette.background,
      surfaceTintColor: Colors.transparent,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    ),

    // Chip theme
    chipTheme: ChipThemeData(
      backgroundColor: palette.background,
      side: BorderSide(color: palette.border),
      labelStyle: GoogleFonts.inter(color: palette.heading),
    ),

    // List tile theme
    listTileTheme: ListTileThemeData(
      iconColor: palette.bodyText,
      textColor: palette.heading,
    ),

    // Icon theme
    iconTheme: IconThemeData(color: palette.bodyText),

    // Switch theme
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return Colors.white;
        }
        return palette.bodyText;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return palette.primary;
        }
        return palette.border;
      }),
    ),

    // Checkbox theme
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return palette.primary;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(Colors.white),
      side: BorderSide(color: palette.border, width: 2),
    ),

    // Radio theme
    radioTheme: RadioThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return palette.primary;
        }
        return palette.bodyText;
      }),
    ),

    // Progress indicator theme
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: palette.primary,
      linearTrackColor: palette.border,
      circularTrackColor: palette.border,
    ),

    // Snackbar theme
    snackBarTheme: SnackBarThemeData(
      backgroundColor: isLight ? palette.heading : palette.secondary,
      contentTextStyle: GoogleFonts.inter(
        color: isLight ? Colors.white : palette.heading,
      ),
      actionTextColor: palette.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),

    // Tab bar theme
    tabBarTheme: TabBarThemeData(
      labelColor: palette.primary,
      unselectedLabelColor: palette.bodyText,
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: palette.primary, width: 2),
      ),
    ),

    // Popup menu theme
    popupMenuTheme: PopupMenuThemeData(
      color: palette.background,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: palette.border),
      ),
    ),

    // Tooltip theme
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: isLight ? palette.heading : palette.secondary,
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: GoogleFonts.inter(
        color: isLight ? Colors.white : palette.heading,
        fontSize: 12,
      ),
    ),
  );
}

/// Light theme using the light color palette.
ThemeData lightTheme() {
  return _buildTheme(AppColors.light, Brightness.light);
}

/// Dark theme using the blue accent palette (default dark theme).
ThemeData darkTheme() {
  return _buildTheme(AppColors.dark, Brightness.dark);
}

/// Optional dark theme using the gold/beige accent palette.
ThemeData darkGoldTheme() {
  return _buildTheme(AppColors.darkGold, Brightness.dark);
}
