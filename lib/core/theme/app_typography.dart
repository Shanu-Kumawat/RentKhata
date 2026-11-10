import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Centralized 5-tier typography system for RentKhata.
///
/// Pairs **Plus Jakarta Sans** for expressive, modern headings with **Inter**
/// for UI, body text, and tabular financial figures.
class AppTypography {
  AppTypography._();

  // ── L1: Hero / Display (Financial Totals, Big KPIs) ─────────────────────
  static TextStyle hero({Color? color}) => GoogleFonts.plusJakartaSans(
        fontSize: 28,
        fontWeight: FontWeight.w800,
        letterSpacing: -0.8,
        color: color,
      );

  // ── L2: Section Titles (Page Headers, Section Headers) ───────────────────
  static TextStyle sectionTitle({Color? color}) => GoogleFonts.plusJakartaSans(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.4,
        color: color,
      );

  static TextStyle titleMedium({Color? color}) => GoogleFonts.plusJakartaSans(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.3,
        color: color,
      );

  // ── L3: Card / Row Titles (Tile Titles, Tenant Names, Room Names) ────────
  static TextStyle cardTitle({Color? color}) => GoogleFonts.inter(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: color,
      );

  // ── L4: Body & Subtitles (Descriptions, Dates, Units, Helper Text) ───────
  static TextStyle body({Color? color}) => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: color,
      );

  static TextStyle bodyMedium({Color? color}) => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: color,
      );

  static TextStyle bodyBold({Color? color}) => GoogleFonts.inter(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: color,
      );

  static TextStyle caption({Color? color}) => GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: color,
      );

  // ── L5: Micro / Badge / Overline (Caps Tags, Month Badges, Count Pills) ───
  static TextStyle badge({Color? color}) => GoogleFonts.inter(
        fontSize: 11.5,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.1,
        color: color,
      );

  static TextStyle overline({Color? color}) => GoogleFonts.inter(
        fontSize: 10.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.6,
        color: color,
      );
}

/// Ergonomic BuildContext extension for effortless theme-aware typography.
extension AppTypographyContextExtension on BuildContext {
  /// L1: Hero amount / Big KPI (e.g. ₹45,000)
  TextStyle get textHero => AppTypography.hero(color: AppColors.onSurfaceOf(this));

  /// L2: Page / Section title (e.g. "Attention Needed")
  TextStyle get textSectionTitle => AppTypography.sectionTitle(color: AppColors.onSurfaceOf(this));

  /// L2: Medium title (e.g. Dialog titles)
  TextStyle get textTitleMedium => AppTypography.titleMedium(color: AppColors.onSurfaceOf(this));

  /// L3: Card / Row title (e.g. "Room 101", "Pending Invoices")
  TextStyle get textCardTitle => AppTypography.cardTitle(color: AppColors.onSurfaceOf(this));

  /// L4: Body / Subtitle (muted secondary text)
  TextStyle get textBody => AppTypography.body(color: AppColors.onSurfaceVariantOf(this));

  /// L4: Body Medium (muted medium-weight text)
  TextStyle get textBodyMedium => AppTypography.bodyMedium(color: AppColors.onSurfaceVariantOf(this));

  /// L4: Body Bold (muted bold text)
  TextStyle get textBodyBold => AppTypography.bodyBold(color: AppColors.onSurfaceVariantOf(this));

  /// L4: Caption (small muted metadata / timestamp)
  TextStyle get textCaption => AppTypography.caption(color: AppColors.onSurfaceVariantOf(this));

  /// L5: Uppercase category tag / overline
  TextStyle get textOverline => AppTypography.overline(color: AppColors.onSurfaceVariantOf(this));

  /// L5: Pill badge
  TextStyle get textBadge => AppTypography.badge(color: AppColors.onSurfaceVariantOf(this));
}
