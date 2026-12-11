import 'package:flutter/material.dart';

/// Centralized color palette for Notice 101.
class AppColors {
  const AppColors._();

  // Brand & Semantic Palette (from Assessment Brief)
  static const Color primary = Color(0xFF0E7490); // 5.1:1 on white / light
  static const Color primaryAccent = Color(0xFF0891B2);
  static const Color primaryLight = Color(0xFFE6F6FA);
  static const Color darkText = Color(0xFF0F2530);
  static const Color error = Color(0xFFE5484D);
  static const Color errorLight = Color(0xFFFDECEC);
  static const Color snackbarAction = Color(0xFFF59E0B);

  // Light Theme Neutrals
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceMuted = Color(0xFFF1F5F9);
  static const Color lightBorder = Color(0xFFE2E8F0);
  static const Color lightSecondaryText = Color(0xFF475569); // > 4.5:1 contrast
  static const Color lightMutedText = Color(0xFF64748B); // > 4.5:1 on white

  // Dark Theme Neutrals
  static const Color darkBackground = Color(0xFF0B141A);
  static const Color darkSurface = Color(0xFF13222B);
  static const Color darkSurfaceUnread = Color(0xFF153240);
  static const Color darkSurfaceMuted = Color(0xFF1B2B35);
  static const Color darkBorder = Color(0xFF233845);
  static const Color darkPrimaryText = Color(0xFFF1F5F9);
  static const Color darkSecondaryText = Color(0xFFA0B4C0);
  static const Color darkMutedText = Color(0xFF8AA0AD);
  static const Color darkPrimaryAccent = Color(0xFF22D3EE);
  static const Color darkErrorSoft = Color(0xFF3A1B1E);
}

/// Theme extension providing semantic notice colors to widgets via [Theme.of].
@immutable
class NoticeColors extends ThemeExtension<NoticeColors> {
  const NoticeColors({
    required this.unreadSurface,
    required this.readSurface,
    required this.mutedSurface,
    required this.unreadBorder,
    required this.readBorder,
    required this.accent,
    required this.accentSoft,
    required this.secondaryText,
    required this.mutedText,
    required this.errorSoft,
  });

  final Color unreadSurface;
  final Color readSurface;
  final Color mutedSurface;
  final Color unreadBorder;
  final Color readBorder;
  final Color accent;
  final Color accentSoft;
  final Color secondaryText;
  final Color mutedText;
  final Color errorSoft;

  static const NoticeColors light = NoticeColors(
    unreadSurface: AppColors.lightSurface,
    readSurface: AppColors.lightSurface,
    mutedSurface: AppColors.lightSurfaceMuted,
    unreadBorder: AppColors.primaryAccent,
    readBorder: AppColors.lightBorder,
    accent: AppColors.primary,
    accentSoft: AppColors.primaryLight,
    secondaryText: AppColors.lightSecondaryText,
    mutedText: AppColors.lightMutedText,
    errorSoft: AppColors.errorLight,
  );

  static const NoticeColors dark = NoticeColors(
    unreadSurface: AppColors.darkSurfaceUnread,
    readSurface: AppColors.darkSurface,
    mutedSurface: AppColors.darkSurfaceMuted,
    unreadBorder: AppColors.darkPrimaryAccent,
    readBorder: AppColors.darkBorder,
    accent: AppColors.darkPrimaryAccent,
    accentSoft: AppColors.darkSurfaceMuted,
    secondaryText: AppColors.darkSecondaryText,
    mutedText: AppColors.darkMutedText,
    errorSoft: AppColors.darkErrorSoft,
  );

  static NoticeColors of(BuildContext context) {
    return Theme.of(context).extension<NoticeColors>() ?? light;
  }

  @override
  NoticeColors copyWith({
    Color? unreadSurface,
    Color? readSurface,
    Color? mutedSurface,
    Color? unreadBorder,
    Color? readBorder,
    Color? accent,
    Color? accentSoft,
    Color? secondaryText,
    Color? mutedText,
    Color? errorSoft,
  }) {
    return NoticeColors(
      unreadSurface: unreadSurface ?? this.unreadSurface,
      readSurface: readSurface ?? this.readSurface,
      mutedSurface: mutedSurface ?? this.mutedSurface,
      unreadBorder: unreadBorder ?? this.unreadBorder,
      readBorder: readBorder ?? this.readBorder,
      accent: accent ?? this.accent,
      accentSoft: accentSoft ?? this.accentSoft,
      secondaryText: secondaryText ?? this.secondaryText,
      mutedText: mutedText ?? this.mutedText,
      errorSoft: errorSoft ?? this.errorSoft,
    );
  }

  @override
  NoticeColors lerp(ThemeExtension<NoticeColors>? other, double t) {
    if (other is! NoticeColors) return this;
    return NoticeColors(
      unreadSurface: Color.lerp(unreadSurface, other.unreadSurface, t)!,
      readSurface: Color.lerp(readSurface, other.readSurface, t)!,
      mutedSurface: Color.lerp(mutedSurface, other.mutedSurface, t)!,
      unreadBorder: Color.lerp(unreadBorder, other.unreadBorder, t)!,
      readBorder: Color.lerp(readBorder, other.readBorder, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      errorSoft: Color.lerp(errorSoft, other.errorSoft, t)!,
    );
  }
}
