import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_colors.dart';

/// Interpolatable theme colors so light/dark transitions animate smoothly
/// through [ThemeData.lerp] instead of snapping on [Brightness].
@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  const AppThemeColors({
    required this.surface,
    required this.surfaceUnread,
    required this.surfaceMuted,
    required this.accentSoft,
    required this.badgeSoft,
    required this.border,
    required this.primaryText,
    required this.secondaryText,
    required this.mutedText,
    required this.primaryAccent,
    required this.errorSoft,
  });

  final Color surface;
  final Color surfaceUnread;
  final Color surfaceMuted;
  final Color accentSoft;
  final Color badgeSoft;
  final Color border;
  final Color primaryText;
  final Color secondaryText;
  final Color mutedText;
  final Color primaryAccent;
  final Color errorSoft;

  static const AppThemeColors light = AppThemeColors(
    surface: AppColors.lightSurface,
    surfaceUnread: AppColors.lightSurface,
    surfaceMuted: AppColors.lightSurfaceMuted,
    accentSoft: AppColors.primaryLight,
    badgeSoft: AppColors.primaryLight,
    border: AppColors.lightBorder,
    primaryText: AppColors.darkText,
    secondaryText: AppColors.lightSecondaryText,
    mutedText: AppColors.lightMutedText,
    primaryAccent: AppColors.primary,
    errorSoft: AppColors.errorLight,
  );

  static const AppThemeColors dark = AppThemeColors(
    surface: AppColors.darkSurface,
    surfaceUnread: AppColors.darkSurfaceUnread,
    surfaceMuted: AppColors.darkSurfaceMuted,
    accentSoft: AppColors.darkSurfaceUnread,
    badgeSoft: AppColors.darkSurfaceMuted,
    border: AppColors.darkBorder,
    primaryText: AppColors.darkPrimaryText,
    secondaryText: AppColors.darkSecondaryText,
    mutedText: AppColors.darkMutedText,
    primaryAccent: AppColors.darkPrimaryAccent,
    errorSoft: AppColors.darkErrorSoft,
  );

  /// Returns the interpolated [AppThemeColors] from the active [Theme],
  /// falling back to [light] or [dark] if no extension was registered.
  static AppThemeColors of(BuildContext context) {
    final theme = Theme.of(context);
    return theme.extension<AppThemeColors>() ??
        (theme.brightness == Brightness.dark ? dark : light);
  }

  @override
  AppThemeColors copyWith({
    Color? surface,
    Color? surfaceUnread,
    Color? surfaceMuted,
    Color? accentSoft,
    Color? badgeSoft,
    Color? border,
    Color? primaryText,
    Color? secondaryText,
    Color? mutedText,
    Color? primaryAccent,
    Color? errorSoft,
  }) {
    return AppThemeColors(
      surface: surface ?? this.surface,
      surfaceUnread: surfaceUnread ?? this.surfaceUnread,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      accentSoft: accentSoft ?? this.accentSoft,
      badgeSoft: badgeSoft ?? this.badgeSoft,
      border: border ?? this.border,
      primaryText: primaryText ?? this.primaryText,
      secondaryText: secondaryText ?? this.secondaryText,
      mutedText: mutedText ?? this.mutedText,
      primaryAccent: primaryAccent ?? this.primaryAccent,
      errorSoft: errorSoft ?? this.errorSoft,
    );
  }

  @override
  AppThemeColors lerp(
    covariant ThemeExtension<AppThemeColors>? other,
    double t,
  ) {
    if (other is! AppThemeColors) return this;
    return AppThemeColors(
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceUnread: Color.lerp(surfaceUnread, other.surfaceUnread, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      accentSoft: Color.lerp(accentSoft, other.accentSoft, t)!,
      badgeSoft: Color.lerp(badgeSoft, other.badgeSoft, t)!,
      border: Color.lerp(border, other.border, t)!,
      primaryText: Color.lerp(primaryText, other.primaryText, t)!,
      secondaryText: Color.lerp(secondaryText, other.secondaryText, t)!,
      mutedText: Color.lerp(mutedText, other.mutedText, t)!,
      primaryAccent: Color.lerp(primaryAccent, other.primaryAccent, t)!,
      errorSoft: Color.lerp(errorSoft, other.errorSoft, t)!,
    );
  }
}
