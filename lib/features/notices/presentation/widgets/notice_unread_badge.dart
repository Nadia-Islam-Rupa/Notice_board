import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/core/theme/app_theme_colors.dart';

/// Displays the current number of unread notices in a high-contrast pill badge.
class NoticeUnreadBadge extends StatelessWidget {
  const NoticeUnreadBadge({super.key, required this.unreadCount});

  final int unreadCount;

  @override
  Widget build(BuildContext context) {
    if (unreadCount <= 0) {
      return const SizedBox.shrink();
    }

    final colors = AppThemeColors.of(context);
    final bgColor = colors.accentSoft;
    final fgColor = colors.primaryAccent;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs + 2,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Text(
        context.tr('unread_count_label', namedArgs: {'count': '$unreadCount'}),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: fgColor,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
