import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_colors.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/core/utils/date_formatter.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';

/// Displays a single notice card with in-place expansion, unread distinction,
/// swipe-to-toggle read state, and optional attachment chip.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.isPending,
    required this.onTap,
    required this.onSwipeToggleRead,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final bool isPending;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final langCode = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final cardBg = isUnread
        ? (isDark ? AppColors.darkSurfaceUnread : AppColors.lightSurface)
        : (isDark ? AppColors.darkSurface : AppColors.lightSurface);
    final borderColor = isUnread
        ? (isDark ? AppColors.darkPrimaryAccent : AppColors.primary).withValues(
            alpha: 0.45,
          )
        : (isDark ? AppColors.darkBorder : AppColors.lightBorder);

    final formattedTime = DateFormatter.formatPublishedTime(
      notice.publishedAt,
      locale: context.locale.toLanguageTag(),
    );
    final categoryLabel = _categoryLabel(notice.category);

    return Dismissible(
      key: ValueKey('dismiss_${notice.id}'),
      direction: DismissDirection.horizontal,
      confirmDismiss: (_) async {
        if (!isPending) {
          onSwipeToggleRead();
        }
        return false;
      },
      background: _SwipeBackground(
        alignment: Alignment.centerLeft,
        isUnreadTarget: isUnread,
      ),
      secondaryBackground: _SwipeBackground(
        alignment: Alignment.centerRight,
        isUnreadTarget: isUnread,
      ),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 220),
        opacity: isUnread ? 1.0 : 0.72,
        child: Material(
          color: cardBg,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            side: BorderSide(color: borderColor, width: isUnread ? 1.4 : 1.0),
          ),
          clipBehavior: Clip.antiAlias,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onTap,
            child: Container(
              decoration: isUnread
                  ? BoxDecoration(
                      border: Border(
                        left: BorderSide(
                          color: isDark
                              ? AppColors.darkPrimaryAccent
                              : AppColors.primary,
                          width: 4,
                        ),
                      ),
                    )
                  : null,
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CategoryIconBox(
                        category: notice.category,
                        isUnread: isUnread,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (isUnread)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                      top: 6,
                                      right: 6,
                                    ),
                                    child: Icon(
                                      Icons.circle,
                                      size: 8,
                                      color: isDark
                                          ? AppColors.darkPrimaryAccent
                                          : AppColors.primary,
                                    ),
                                  ),
                                Expanded(
                                  child: Text(
                                    notice.localizedTitle(langCode),
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                          fontWeight: isUnread
                                              ? FontWeight.w700
                                              : FontWeight.w500,
                                        ),
                                  ),
                                ),
                                if (isUnread) ...[
                                  const SizedBox(width: AppSpacing.xs),
                                  _NewBadge(),
                                ],
                              ],
                            ),
                            const SizedBox(height: AppSpacing.xxs),
                            Text(
                              '$formattedTime · $categoryLabel',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppSpacing.xxs),
                      Icon(
                        isExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        size: 20,
                        color: isDark
                            ? AppColors.darkSecondaryText
                            : AppColors.lightSecondaryText,
                      ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeInOut,
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? Padding(
                            padding: const EdgeInsets.only(
                              top: AppSpacing.sm,
                              left: 52,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Divider(
                                  height: 1,
                                  color: isDark
                                      ? AppColors.darkBorder
                                      : AppColors.lightBorder,
                                ),
                                const SizedBox(height: AppSpacing.sm),
                                Text(
                                  notice.localizedBody(langCode),
                                  style: Theme.of(context).textTheme.bodyMedium,
                                ),
                                if (notice.attachmentUrl != null) ...[
                                  const SizedBox(height: AppSpacing.sm),
                                  ActionChip(
                                    avatar: Icon(
                                      Icons.attach_file_rounded,
                                      size: 16,
                                      color: isDark
                                          ? AppColors.darkPrimaryAccent
                                          : AppColors.primary,
                                    ),
                                    label: Text('attachment_label'.tr()),
                                    onPressed: () =>
                                        onAttachmentTap(notice.attachmentUrl!),
                                  ),
                                ],
                              ],
                            ),
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  String _categoryLabel(NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => 'category_exams'.tr(),
      NoticeCategory.classes => 'category_classes'.tr(),
      NoticeCategory.general => 'category_general'.tr(),
    };
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isUnread
        ? (isDark ? AppColors.darkSurfaceMuted : AppColors.primaryLight)
        : (isDark ? AppColors.darkSurfaceMuted : AppColors.lightSurfaceMuted);
    final iconColor = isUnread
        ? (isDark ? AppColors.darkPrimaryAccent : AppColors.primary)
        : (isDark ? AppColors.darkMutedText : AppColors.lightMutedText);

    final iconData = switch (category) {
      NoticeCategory.exams => Icons.assignment_outlined,
      NoticeCategory.classes => Icons.videocam_outlined,
      NoticeCategory.general => Icons.campaign_outlined,
    };

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Icon(iconData, color: iconColor, size: 20),
    );
  }
}

class _NewBadge extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurfaceMuted : AppColors.primaryLight,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Text(
        'badge_new'.tr(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: isDark ? AppColors.darkPrimaryAccent : AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SwipeBackground extends StatelessWidget {
  const _SwipeBackground({
    required this.alignment,
    required this.isUnreadTarget,
  });

  final Alignment alignment;
  final bool isUnreadTarget;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUnreadTarget
                ? Icons.mark_email_read_outlined
                : Icons.mark_email_unread_outlined,
            color: AppColors.primary,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            isUnreadTarget ? 'swipe_mark_read'.tr() : 'swipe_mark_unread'.tr(),
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}
