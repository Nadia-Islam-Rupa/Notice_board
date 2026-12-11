import 'package:flutter/material.dart';

/// Centralized color palette for light and dark themes.
class AppColors {
  const AppColors._();

  // Brand & Semantic Palette (from Assessment Brief)
  static const Color primary = Color(0xFF0891B2);
  static const Color primaryLight = Color(0xFFE6F6FA);
  static const Color darkText = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);
  static const Color errorLight = Color(0xFFFDECEC);

  // Light Theme Neutrals
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFF1F5F9);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightSecondaryText = Color(0xFF526570);
  static const Color lightMutedText = Color(0xFF7B8D98);

  // Dark Theme Neutrals
  static const Color darkBackground = Color(0xFF0B141A);
  static const Color darkSurface = Color(0xFF13222B);
  static const Color darkSurfaceUnread = Color(0xFF153240);
  static const Color darkSurfaceMuted = Color(0xFF1B2B35);
  static const Color darkBorder = Color(0xFF233845);
  static const Color darkPrimaryText = Color(0xFFF1F5F9);
  static const Color darkSecondaryText = Color(0xFFA0B4C0);
  static const Color darkMutedText = Color(0xFF6F8592);
  static const Color darkPrimaryAccent = Color(0xFF22D3EE);
  static const Color darkErrorSoft = Color(0xFF3A1B1E);

  // Category Accents
  static const Color examsAccent = Color(0xFF0891B2);
  static const Color classesAccent = Color(0xFF0D9488);
  static const Color generalAccent = Color(0xFF64748B);
}
