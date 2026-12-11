import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/app/providers/app_providers.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_dependencies.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_provider.dart';
import 'package:notice_board/features/notices/presentation/state/notice_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_body.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_filter_chips.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_header.dart';

/// Main Notice 101 screen with filtering, pull-to-refresh, and in-place expansion.
class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticeControllerProvider);
    final controller = ref.read(noticeControllerProvider.notifier);
    final mockConfig = ref.watch(mockApiConfigProvider);

    ref.listen<NoticeActionError?>(
      noticeControllerProvider.select((s) => s.actionError),
      (previous, next) {
        if (next == null || next.sequence == previous?.sequence) return;
        final key = switch (next.type) {
          NoticeActionType.markRead => 'save_failed_mark_read',
          NoticeActionType.markUnread => 'save_failed_mark_unread',
          NoticeActionType.markAllRead => 'save_failed_mark_all',
          NoticeActionType.refresh => 'save_failed_refresh',
        };
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              duration: AppConstants.snackbarDuration,
              content: Text(context.tr(key)),
              action: SnackBarAction(
                label: context.tr('retry_upper'),
                onPressed: () => controller.retryAction(next),
              ),
            ),
          );
      },
    );

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            NoticeHeader(
              unreadCount: state.unreadCount,
              isBulkMarking: state.isBulkMarking,
              isVerificationDelay:
                  mockConfig.responseDelay == AppConstants.verificationApiDelay,
              onMarkAllRead: controller.markAllRead,
              onToggleTheme: () => ref
                  .read(themeModeControllerProvider.notifier)
                  .toggle(Theme.of(context).brightness),
              onDebugAction: (action) {
                switch (action) {
                  case MockDebugAction.toggleDelay:
                    mockConfig.responseDelay =
                        mockConfig.responseDelay ==
                            AppConstants.verificationApiDelay
                        ? AppConstants.demoApiDelay
                        : AppConstants.verificationApiDelay;
                    (context as Element).markNeedsBuild();
                  case MockDebugAction.simulateLoading:
                    controller.resetAndReload();
                  case MockDebugAction.simulateLoadError:
                    mockConfig.failNextLoad = true;
                    controller.resetAndReload();
                  case MockDebugAction.simulateEmpty:
                    mockConfig.returnEmptyNextLoad = true;
                    controller.resetAndReload();
                  case MockDebugAction.failNextSave:
                    mockConfig.failNextSave = true;
                }
              },
            ),
            if (state.showFilterChips) ...[
              NoticeFilterChips(
                selectedFilter: state.selectedFilter,
                selectedCategory: state.selectedCategory,
                unreadCount: state.unreadCount,
                onSelectFilter: controller.setFilter,
                onSelectCategory: controller.setCategory,
              ),
              const SizedBox(height: AppSpacing.xs),
            ],
            Expanded(
              child: NoticeBody(
                state: state,
                onRefresh: () => controller.loadNotices(isRefresh: true),
                onRetry: controller.loadNotices,
                onToggleNotice: controller.toggleNotice,
                onSetReadState: controller.setReadState,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
