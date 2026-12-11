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
    required this.serverTime,
    required this.isExpanded,
    required this.isPending,
    required this.onTap,
    required this.onSwipeToggleRead,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final DateTime? serverTime;
  final bool isExpanded;
  final bool isPending;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final colors = NoticeColors.of(context);
    final langCode = context.locale.languageCode;
    final isUnread = !notice.isRead;
    final title = notice.localizedTitle(langCode);

    final cardBg = isUnread ? colors.unreadSurface : colors.readSurface;
    final borderColor = isUnread
        ? colors.unreadBorder.withValues(alpha: 0.45)
        : colors.readBorder;

    final formattedTime = DateFormatter.formatRelative(
      notice.publishedAt,
      referenceTime: serverTime,
      locale: context.locale.toLanguageTag(),
    );
    final categoryLabel = _categoryLabel(context, notice.category);
    final shouldFade = !isUnread && !isExpanded;

    return Semantics(
      button: true,
      label: isUnread
          ? '${context.tr('unread_semantic_label')}, $title, $formattedTime, $categoryLabel'
          : '$title, $formattedTime, $categoryLabel',
      child: Dismissible(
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
          duration: AppSpacing.cardAnimDuration,
          opacity: shouldFade ? AppSpacing.readCardOpacity : 1.0,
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
                          left: BorderSide(color: colors.accent, width: 4),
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
                                        color: colors.accent,
                                      ),
                                    ),
                                  Expanded(
                                    child: Text(
                                      title,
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
                                    const _NewBadge(),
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
                          color: colors.secondaryText,
                        ),
                      ],
                    ),
                    AnimatedSize(
                      duration: AppSpacing.cardAnimDuration,
                      curve: Curves.easeInOut,
                      alignment: Alignment.topCenter,
                      child: isExpanded
                          ? Padding(
                              padding: const EdgeInsets.only(
                                top: AppSpacing.sm,
                                left: AppSpacing.cardBodyIndent,
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Divider(height: 1, color: colors.readBorder),
                                  const SizedBox(height: AppSpacing.sm),
                                  Text(
                                    notice.localizedBody(langCode),
                                    style: Theme.of(
                                      context,
                                    ).textTheme.bodyMedium,
                                  ),
                                  if (notice.attachmentUrl != null) ...[
                                    const SizedBox(height: AppSpacing.sm),
                                    ActionChip(
                                      avatar: Icon(
                                        Icons.attach_file_rounded,
                                        size: 16,
                                        color: colors.accent,
                                      ),
                                      label: Text(
                                        context.tr('attachment_label'),
                                      ),
                                      onPressed: () => onAttachmentTap(
                                        notice.attachmentUrl!,
                                      ),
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
      ),
    );
  }

  String _categoryLabel(BuildContext context, NoticeCategory category) {
    return switch (category) {
      NoticeCategory.exams => context.tr('category_exams'),
      NoticeCategory.classes => context.tr('category_classes'),
      NoticeCategory.general => context.tr('category_general'),
    };
  }
}

class _CategoryIconBox extends StatelessWidget {
  const _CategoryIconBox({required this.category, required this.isUnread});

  final NoticeCategory category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final colors = NoticeColors.of(context);
    final bgColor = isUnread ? colors.accentSoft : colors.mutedSurface;
    final iconColor = isUnread ? colors.accent : colors.mutedText;

    final iconData = switch (category) {
      NoticeCategory.exams => Icons.campaign_outlined,
      NoticeCategory.classes => Icons.videocam_outlined,
      NoticeCategory.general => Icons.description_outlined,
    };

    return Container(
      width: AppSpacing.iconBoxSize,
      height: AppSpacing.iconBoxSize,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Icon(iconData, color: iconColor, size: 20),
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge();

  @override
  Widget build(BuildContext context) {
    final colors = NoticeColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: colors.accentSoft,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      child: Text(
        context.tr('badge_new'),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: colors.accent,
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
    final colors = NoticeColors.of(context);
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: colors.accent.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isUnreadTarget
                ? Icons.mark_email_read_outlined
                : Icons.mark_email_unread_outlined,
            color: colors.accent,
            size: 20,
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            isUnreadTarget
                ? context.tr('swipe_mark_read')
                : context.tr('swipe_mark_unread'),
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: colors.accent),
          ),
        ],
      ),
    );
  }
}
