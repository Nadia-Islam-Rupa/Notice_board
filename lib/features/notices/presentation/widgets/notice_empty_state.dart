import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/core/theme/app_theme_colors.dart';

/// Friendly empty state for either an empty notice board or an empty Unread filter.
class NoticeEmptyState extends StatelessWidget {
  const NoticeEmptyState({super.key, required this.isUnreadFilterEmpty});

  final bool isUnreadFilterEmpty;

  @override
  Widget build(BuildContext context) {
    final colors = AppThemeColors.of(context);
    final circleBg = colors.accentSoft;
    final iconColor = colors.primaryAccent;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: circleBg,
                shape: BoxShape.circle,
              ),
              child: Icon(
                isUnreadFilterEmpty
                    ? Icons.done_all_rounded
                    : Icons.campaign_outlined,
                size: 34,
                color: iconColor,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              isUnreadFilterEmpty
                  ? context.tr('unread_empty_title')
                  : context.tr('empty_title'),
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              isUnreadFilterEmpty
                  ? context.tr('unread_empty_subtitle')
                  : context.tr('empty_subtitle'),
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
