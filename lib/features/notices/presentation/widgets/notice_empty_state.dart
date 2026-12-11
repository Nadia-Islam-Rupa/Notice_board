import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/core/theme/app_theme_colors.dart';

enum EmptyStateReason { noNotices, unreadCaughtUp, categoryEmpty }

/// Friendly empty state for an empty notice board, Unread filter, or empty category.
class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({super.key, required this.reason});

  final EmptyStateReason reason;

  @override
  Widget build(BuildContext context) {
    final colors = AppThemeColors.of(context);
    final (icon, titleKey, subtitleKey) = switch (reason) {
      EmptyStateReason.unreadCaughtUp => (
        Icons.done_all_rounded,
        'unread_empty_title',
        'unread_empty_subtitle',
      ),
      EmptyStateReason.categoryEmpty => (
        Icons.filter_none_rounded,
        'category_empty_title',
        'category_empty_subtitle',
      ),
      EmptyStateReason.noNotices => (
        Icons.campaign_outlined,
        'empty_title',
        'empty_subtitle',
      ),
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: AppSpacing.stateCircleSize,
              height: AppSpacing.stateCircleSize,
              decoration: BoxDecoration(
                color: colors.accentSoft,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: AppSpacing.stateIconSize,
                color: colors.primaryAccent,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              context.tr(titleKey),
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              context.tr(subtitleKey),
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
