import 'package:flutter/material.dart';

/// ─────────────────────────────────────────────────────────────────────────────
/// Earth Movers Academy — Color System
/// ─────────────────────────────────────────────────────────────────────────────
///
/// USAGE RULE: Never hardcode hex values outside this file.
///
///   // ✅ Correct — reads from theme, works in both light & dark
///   color: AppColors.textPrimary(context)
///
///   // ❌ Wrong — breaks in dark mode
///   color: Color(0xFF0F172A)
///
/// ─────────────────────────────────────────────────────────────────────────────

class AppColors {
  AppColors._();

  // ─────────────────────────────────────────────────────────────────────────────
  // BRAND
  // ─────────────────────────────────────────────────────────────────────────────
  static const Color primary    = Color(0xFF2563EB); // Blue 600 — same in both modes
  static const Color primaryDim = Color(0xFF1D4ED8); // Blue 700 — hover/pressed

  // ─────────────────────────────────────────────────────────────────────────────
  // LIGHT MODE — Raw tokens
  // ─────────────────────────────────────────────────────────────────────────────
  static const Color _lightBg          = Color(0xFFF8FAFC); // Slate 50
  static const Color _lightSurface     = Color(0xFFFFFFFF); // White
  static const Color _lightBorder      = Color(0xFFE2E8F0); // Slate 200
  static const Color _lightBorderLight = Color(0xFFF1F5F9); // Slate 100

  static const Color _lightText1 = Color(0xFF0F172A); // Slate 900 — primary text
  static const Color _lightText2 = Color(0xFF334155); // Slate 700 — description
  static const Color _lightText3 = Color(0xFF64748B); // Slate 500 — label
  static const Color _lightText4 = Color(0xFF94A3B8); // Slate 400 — metadata

  // ─────────────────────────────────────────────────────────────────────────────
  // DARK MODE — Raw tokens
  // ─────────────────────────────────────────────────────────────────────────────
  static const Color _darkBg          = Color(0xFF0B1120); // Deep navy
  static const Color _darkSurface     = Color(0xFF131C30); // Card surface
  static const Color _darkBorder      = Color(0xFF1E2D45); // Subtle border
  static const Color _darkBorderLight = Color(0xFF172033); // Even subtler

  static const Color _darkText1 = Color(0xFFF1F5F9); // Slate 100 — primary text
  static const Color _darkText2 = Color(0xFFCBD5E1); // Slate 300 — description
  static const Color _darkText3 = Color(0xFF94A3B8); // Slate 400 — label
  static const Color _darkText4 = Color(0xFF475569); // Slate 600 — metadata

  // ─────────────────────────────────────────────────────────────────────────────
  // SEMANTIC ACCESSORS — Use these everywhere in the app
  // ─────────────────────────────────────────────────────────────────────────────

  static bool _isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  // Backgrounds
  static Color background(BuildContext context) =>
      _isDark(context) ? _darkBg : _lightBg;

  static Color surface(BuildContext context) =>
      _isDark(context) ? _darkSurface : _lightSurface;

  // Borders
  static Color border(BuildContext context) =>
      _isDark(context) ? _darkBorder : _lightBorder;

  static Color borderLight(BuildContext context) =>
      _isDark(context) ? _darkBorderLight : _lightBorderLight;

  // Text
  static Color textPrimary(BuildContext context) =>
      _isDark(context) ? _darkText1 : _lightText1;

  static Color textSecondary(BuildContext context) =>
      _isDark(context) ? _darkText2 : _lightText2;

  static Color textLabel(BuildContext context) =>
      _isDark(context) ? _darkText3 : _lightText3;

  static Color textMuted(BuildContext context) =>
      _isDark(context) ? _darkText4 : _lightText4;

  // ─────────────────────────────────────────────────────────────────────────────
  // STATUS PALETTE — semantic colors used by AppStatusBadge & AppStatusToggle
  // Each status has: background, text, border (all mode-aware)
  // ─────────────────────────────────────────────────────────────────────────────

  // ── Active / Valid / Completed / Delivered ───────────────────────────────────
  static Color statusGreenBg(BuildContext context) =>
      _isDark(context) ? const Color(0xFF052E16) : const Color(0xFFF0FDF4);
  static Color statusGreenText(BuildContext context) =>
      _isDark(context) ? const Color(0xFF4ADE80) : const Color(0xFF15803D);
  static Color statusGreenBorder(BuildContext context) =>
      _isDark(context) ? const Color(0xFF14532D) : const Color(0xFFBBF7D0);

  // ── Warning / Pending / Unread / Ongoing ─────────────────────────────────────
  static Color statusAmberBg(BuildContext context) =>
      _isDark(context) ? const Color(0xFF2D1B00) : const Color(0xFFFFFBEB);
  static Color statusAmberText(BuildContext context) =>
      _isDark(context) ? const Color(0xFFFCD34D) : const Color(0xFFB45309);
  static Color statusAmberBorder(BuildContext context) =>
      _isDark(context) ? const Color(0xFF451A03) : const Color(0xFFFDE68A);

  // ── Error / Revoked / Expelled / Discard ─────────────────────────────────────
  static Color statusRedBg(BuildContext context) =>
      _isDark(context) ? const Color(0xFF2D0A0A) : const Color(0xFFFEF2F2);
  static Color statusRedText(BuildContext context) =>
      _isDark(context) ? const Color(0xFFF87171) : const Color(0xFFDC2626);
  static Color statusRedBorder(BuildContext context) =>
      _isDark(context) ? const Color(0xFF450A0A) : const Color(0xFFFECACA);

  // ── Info / Blue / Read ───────────────────────────────────────────────────────
  static Color statusBlueBg(BuildContext context) =>
      _isDark(context) ? const Color(0xFF0C1A3D) : const Color(0xFFEFF6FF);
  static Color statusBlueText(BuildContext context) =>
      _isDark(context) ? const Color(0xFF93C5FD) : const Color(0xFF1D4ED8);
  static Color statusBlueBorder(BuildContext context) =>
      _isDark(context) ? const Color(0xFF1E3A5F) : const Color(0xFFBFDBFE);

  // ── Neutral / Inactive / Not Started / Expired ───────────────────────────────
  static Color statusGrayBg(BuildContext context) =>
      _isDark(context) ? const Color(0xFF1A2030) : const Color(0xFFF1F5F9);
  static Color statusGrayText(BuildContext context) =>
      _isDark(context) ? const Color(0xFF94A3B8) : const Color(0xFF475569);
  static Color statusGrayBorder(BuildContext context) =>
      _isDark(context) ? const Color(0xFF1E2D45) : const Color(0xFFCBD5E1);

  // ── Toggle track colors ───────────────────────────────────────────────────────
  static Color toggleActiveTrack(BuildContext context) =>
      _isDark(context) ? const Color(0xFF1D4ED8) : const Color(0xFF2563EB);
  static Color toggleInactiveTrack(BuildContext context) =>
      _isDark(context) ? const Color(0xFF1E2D45) : const Color(0xFFE2E8F0);

  // ─────────────────────────────────────────────────────────────────────────────
  // BANNER COLORS — for InfoBanner / WarningBanner
  // ─────────────────────────────────────────────────────────────────────────────
  static Color infoBannerBg(BuildContext context) =>
      _isDark(context) ? const Color(0xFF0C1A3D) : const Color(0xFFEFF6FF);
  static Color infoBannerBorder(BuildContext context) =>
      _isDark(context) ? const Color(0xFF1E3A5F) : const Color(0xFF2563EB);
  static Color infoBannerText(BuildContext context) =>
      _isDark(context) ? const Color(0xFF93C5FD) : const Color(0xFF1D4ED8);

  static Color warnBannerBg(BuildContext context) =>
      _isDark(context) ? const Color(0xFF2D1B00) : const Color(0xFFFFFBEB);
  static Color warnBannerBorder(BuildContext context) =>
      _isDark(context) ? const Color(0xFF451A03) : const Color(0xFFB45309);
  static Color warnBannerText(BuildContext context) =>
      _isDark(context) ? const Color(0xFFFCD34D) : const Color(0xFFB45309);

  static Color critBannerBg(BuildContext context) =>
      _isDark(context) ? const Color(0xFF2D0A0A) : const Color(0xFFFEF2F2);
  static Color critBannerBorder(BuildContext context) =>
      _isDark(context) ? const Color(0xFF450A0A) : const Color(0xFFDC2626);
  static Color critBannerText(BuildContext context) =>
      _isDark(context) ? const Color(0xFFF87171) : const Color(0xFFDC2626);
}
