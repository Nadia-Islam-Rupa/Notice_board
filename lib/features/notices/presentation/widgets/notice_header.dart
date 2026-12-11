import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/localization/localization_config.dart';
import 'package:notice_board/core/theme/app_colors.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_unread_badge.dart';

enum MockDebugAction {
  toggleDelay,
  failNextLoad,
  failNextSave,
  emptyNextLoad,
  resetReadStates,
}

/// Top header with screen title, unread badge, Mark all read, and utility actions.
class NoticeHeader extends StatelessWidget {
  const NoticeHeader({
    super.key,
    required this.unreadCount,
    required this.isBulkMarking,
    required this.isVerificationDelay,
    required this.onMarkAllRead,
    required this.onToggleTheme,
    required this.onDebugAction,
  });

  final int unreadCount;
  final bool isBulkMarking;
  final bool isVerificationDelay;
  final VoidCallback onMarkAllRead;
  final VoidCallback onToggleTheme;
  final ValueChanged<MockDebugAction> onDebugAction;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final primaryColor = isDark
        ? AppColors.darkPrimaryAccent
        : AppColors.primary;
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
                icon: Icons.translate_rounded,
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
                icon: Icon(
                  isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
                  size: 20,
                ),
              ),
              PopupMenuButton<MockDebugAction>(
                tooltip: 'debug_menu_title'.tr(),
                icon: const Icon(Icons.tune_rounded, size: 20),
                onSelected: onDebugAction,
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: MockDebugAction.toggleDelay,
                    child: Row(
                      children: [
                        Icon(
                          isVerificationDelay
                              ? Icons.timer_outlined
                              : Icons.bolt_rounded,
                          size: 18,
                          color: primaryColor,
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Text(
                          isVerificationDelay
                              ? 'debug_delay_500ms'.tr()
                              : 'debug_delay_5s'.tr(),
                        ),
                      ],
                    ),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem(
                    value: MockDebugAction.failNextLoad,
                    child: Text('debug_fail_next_load'.tr()),
                  ),
                  PopupMenuItem(
                    value: MockDebugAction.failNextSave,
                    child: Text('debug_fail_next_save'.tr()),
                  ),
                  PopupMenuItem(
                    value: MockDebugAction.emptyNextLoad,
                    child: Text('debug_empty_next_load'.tr()),
                  ),
                  const PopupMenuDivider(),
                  PopupMenuItem(
                    value: MockDebugAction.resetReadStates,
                    child: Text(
                      'debug_reset_read_states'.tr(),
                      style: const TextStyle(color: AppColors.error),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                isVerificationDelay
                    ? '${AppConstants.verificationApiDelay.inSeconds}s'
                    : '${AppConstants.demoApiDelay.inMilliseconds}ms',
                style: Theme.of(context).textTheme.labelSmall,
              ),
              const SizedBox(width: AppSpacing.sm),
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
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xs + 2,
          vertical: AppSpacing.xxs + 1,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
          border: Border.all(
            color: isDark ? AppColors.darkBorder : AppColors.lightBorder,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 14),
            const SizedBox(width: AppSpacing.xxs),
            Text(label, style: Theme.of(context).textTheme.labelSmall),
          ],
        ),
      ),
    );
  }
}
