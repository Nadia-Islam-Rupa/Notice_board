import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_colors.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';

/// Filter chips for All / Unread and bonus Category filters.
class NoticeFilterChips extends StatelessWidget {
  const NoticeFilterChips({
    super.key,
    required this.selectedFilter,
    required this.selectedCategory,
    required this.unreadCount,
    required this.onSelectFilter,
    required this.onSelectCategory,
  });

  final NoticeFilter selectedFilter;
  final NoticeCategory? selectedCategory;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelectFilter;
  final ValueChanged<NoticeCategory> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    final unreadLabel = unreadCount > 0
        ? '${context.tr('filter_unread')} ($unreadCount)'
        : context.tr('filter_unread');

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xxs,
      ),
      child: Wrap(
        spacing: AppSpacing.xs,
        runSpacing: AppSpacing.xs,
        children: [
          _FilterPill(
            label: context.tr('filter_all'),
            selected: selectedFilter == NoticeFilter.all,
            onTap: () => onSelectFilter(NoticeFilter.all),
          ),
          _FilterPill(
            label: unreadLabel,
            selected: selectedFilter == NoticeFilter.unread,
            onTap: () => onSelectFilter(NoticeFilter.unread),
          ),
          _FilterPill(
            label: context.tr('category_exams'),
            selected: selectedCategory == NoticeCategory.exams,
            onTap: () => onSelectCategory(NoticeCategory.exams),
          ),
          _FilterPill(
            label: context.tr('category_classes'),
            selected: selectedCategory == NoticeCategory.classes,
            onTap: () => onSelectCategory(NoticeCategory.classes),
          ),
          _FilterPill(
            label: context.tr('category_general'),
            selected: selectedCategory == NoticeCategory.general,
            onTap: () => onSelectCategory(NoticeCategory.general),
          ),
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final activeBg = AppColors.primary;
    final inactiveBg = isDark ? AppColors.darkSurface : AppColors.lightSurface;
    final borderColor = selected
        ? activeBg
        : (isDark ? AppColors.darkBorder : AppColors.lightBorder);
    final textColor = selected
        ? Colors.white
        : (isDark ? AppColors.darkPrimaryText : AppColors.darkText);

    return Material(
      color: selected ? activeBg : inactiveBg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        side: BorderSide(color: borderColor),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm + 2,
            vertical: AppSpacing.xxs + 3,
          ),
          child: Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: textColor,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
