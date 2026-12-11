import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/localization/localization_config.dart';
import 'package:notice_board/core/theme/app_colors.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_unread_badge.dart';

enum MockDebugAction { toggleDelay, failNextLoad, failNextSave, emptyNextLoad }

/// Top header with screen title, unread badge, Mark all read, and utility actions.
class NoticeHeader extends StatelessWidget {
  const NoticeHeader({
    super.key,
    required this.unreadCount,
    required this.isBulkMarking,
    required this.showActions,
    required this.isVerificationDelay,
    required this.onMarkAllRead,
    required this.onToggleTheme,
    required this.onDebugAction,
  });

  final int unreadCount;
  final bool isBulkMarking;
  final bool showActions;
  final bool isVerificationDelay;
  final VoidCallback onMarkAllRead;
  final VoidCallback onToggleTheme;
  final ValueChanged<MockDebugAction> onDebugAction;

  @override
  Widget build(BuildContext context) {
    final colors = NoticeColors.of(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isBangla = context.locale.languageCode == 'bn';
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
                context.tr('notices_title'),
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (showActions) ...[
                const SizedBox(width: AppSpacing.xs),
                NoticeUnreadBadge(unreadCount: unreadCount),
                const Spacer(),
                TextButton(
                  onPressed: canMarkAll ? onMarkAllRead : null,
                  style: TextButton.styleFrom(
                    foregroundColor: colors.accent,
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
                            color: colors.accent,
                          ),
                        )
                      : Text(
                          context.tr('mark_all_read'),
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                ),
              ],
            ],
          ),
          if (showActions)
            Row(
              children: [
                _UtilityChipButton(
                  label: isBangla
                      ? context.tr('language_english')
                      : context.tr('language_bangla'),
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
                  tooltip: context.tr('toggle_theme'),
                  visualDensity: VisualDensity.compact,
                  onPressed: onToggleTheme,
                  icon: Icon(
                    isDark
                        ? Icons.light_mode_outlined
                        : Icons.dark_mode_outlined,
                    size: 20,
                  ),
                ),
                if (kDebugMode) _buildDebugMenu(context, colors),
              ],
            ),
        ],
      ),
    );
  }

  Widget _buildDebugMenu(BuildContext context, NoticeColors colors) {
    return PopupMenuButton<MockDebugAction>(
      tooltip: context.tr('debug_menu_title'),
      icon: const Icon(Icons.bug_report_outlined, size: 20),
      onSelected: onDebugAction,
      itemBuilder: (context) => [
        PopupMenuItem(
          value: MockDebugAction.toggleDelay,
          child: Row(
            children: [
              Icon(
                isVerificationDelay ? Icons.bolt_rounded : Icons.timer_outlined,
                size: 18,
                color: colors.accent,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                isVerificationDelay
                    ? context.tr('debug_delay_500ms')
                    : context.tr('debug_delay_5s'),
              ),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: MockDebugAction.failNextLoad,
          child: Text(context.tr('debug_fail_next_load')),
        ),
        PopupMenuItem(
          value: MockDebugAction.failNextSave,
          child: Text(context.tr('debug_fail_next_save')),
        ),
        PopupMenuItem(
          value: MockDebugAction.emptyNextLoad,
          child: Text(context.tr('debug_empty_next_load')),
        ),
      ],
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
    final colors = NoticeColors.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm,
          vertical: AppSpacing.xxs + 2,
        ),
        decoration: BoxDecoration(
          color: colors.accentSoft,
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 15, color: colors.accent),
            const SizedBox(width: AppSpacing.xxs + 1),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: colors.accent,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
