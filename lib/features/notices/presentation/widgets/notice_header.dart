import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/localization/localization_config.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/core/theme/app_theme_colors.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_unread_badge.dart';

/// Top header with screen title, unread badge, Mark all read, and utility actions.
class NoticeHeader extends StatelessWidget {
  const NoticeHeader({
    super.key,
    required this.unreadCount,
    required this.isBulkMarking,
    required this.onMarkAllRead,
    required this.onToggleTheme,
  });

  final int unreadCount;
  final bool isBulkMarking;
  final VoidCallback onMarkAllRead;
  final VoidCallback onToggleTheme;

  @override
  Widget build(BuildContext context) {
    final colors = AppThemeColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = colors.primaryAccent;
    final currentLocale = context.locale;
    final isBangla = currentLocale.languageCode == 'bn';
    final canMarkAll = unreadCount > 0 && !isBulkMarking;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.sm,
        AppSpacing.xs,
        AppSpacing.xs,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'notices_title'.tr(),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(width: AppSpacing.xs),
              NoticeUnreadBadge(unreadCount: unreadCount),
              const Spacer(),
              TextButton(
                onPressed: canMarkAll ? onMarkAllRead : null,
                style: TextButton.styleFrom(
                  foregroundColor: primaryColor,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                  ),
                ),
                child: isBulkMarking
                    ? SizedBox(
                        width: 14,
                        height: 14,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: primaryColor,
                        ),
                      )
                    : Text(
                        'mark_all_read'.tr(),
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
              ),
            ],
          ),
          Row(
            children: [
              _UtilityChipButton(
                label: isBangla
                    ? 'language_english'.tr()
                    : 'language_bangla'.tr(),
                icon: Icons.language_rounded,
                onTap: () {
                  final next = isBangla
                      ? LocalizationConfig.english
                      : LocalizationConfig.bangla;
                  context.setLocale(next);
                },
              ),
              const SizedBox(width: AppSpacing.xs),
              IconButton(
                tooltip: 'toggle_theme'.tr(),
                visualDensity: VisualDensity.compact,
                onPressed: onToggleTheme,
                icon: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  transitionBuilder: (child, animation) => RotationTransition(
                    turns: Tween<double>(begin: 0.75, end: 1.0).animate(
                      animation,
                    ),
                    child: FadeTransition(opacity: animation, child: child),
                  ),
                  child: Icon(
                    isDark
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                    key: ValueKey(isDark),
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _UtilityChipButton extends StatelessWidget {
  const _UtilityChipButton({
    required this.label,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = AppThemeColors.of(context);
    final fillColor = colors.accentSoft;
    final fgColor = colors.primaryAccent;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xxs + 2,
        ),
        decoration: BoxDecoration(
          color: fillColor,
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: fgColor),
            const SizedBox(width: AppSpacing.xxs + 1),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: fgColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
