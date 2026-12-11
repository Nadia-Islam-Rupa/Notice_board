import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/theme/app_colors.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';

/// Accessible filter chips for All / Unread and bonus Category filters.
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
    final formattedCount = NumberFormat.decimalPattern(
      context.locale.toLanguageTag(),
    ).format(unreadCount);
    final unreadLabel = unreadCount > 0
        ? context.tr(
            'filter_unread_count',
            namedArgs: {'count': formattedCount},
          )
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
          _buildChip(
            context,
            label: context.tr('filter_all'),
            selected:
                selectedFilter == NoticeFilter.all && selectedCategory == null,
            onSelected: (_) => onSelectFilter(NoticeFilter.all),
          ),
          _buildChip(
            context,
            label: unreadLabel,
            selected: selectedFilter == NoticeFilter.unread,
            onSelected: (_) => onSelectFilter(NoticeFilter.unread),
          ),
          _buildChip(
            context,
            label: context.tr('category_exams'),
            selected: selectedCategory == NoticeCategory.exams,
            onSelected: (_) => onSelectCategory(NoticeCategory.exams),
          ),
          _buildChip(
            context,
            label: context.tr('category_classes'),
            selected: selectedCategory == NoticeCategory.classes,
            onSelected: (_) => onSelectCategory(NoticeCategory.classes),
          ),
          _buildChip(
            context,
            label: context.tr('category_general'),
            selected: selectedCategory == NoticeCategory.general,
            onSelected: (_) => onSelectCategory(NoticeCategory.general),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(
    BuildContext context, {
    required String label,
    required bool selected,
    required ValueChanged<bool> onSelected,
  }) {
    final colors = NoticeColors.of(context);
    final theme = Theme.of(context);

    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: onSelected,
      showCheckmark: false,
      materialTapTargetSize: MaterialTapTargetSize.padded,
      selectedColor: theme.colorScheme.primary,
      backgroundColor: colors.readSurface,
      side: BorderSide(
        color: selected ? theme.colorScheme.primary : colors.readBorder,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      ),
      labelStyle: theme.textTheme.labelMedium?.copyWith(
        color: selected
            ? theme.colorScheme.onPrimary
            : theme.colorScheme.onSurface,
        fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
      ),
    );
  }
}
