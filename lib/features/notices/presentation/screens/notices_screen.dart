import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/app/providers/app_providers.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/storage/local_storage_provider.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_provider.dart';
import 'package:notice_board/features/notices/presentation/state/notice_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_empty_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_error_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_filter_chips.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_header.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_skeleton.dart';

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
        _showSnackBar(
          context,
          _actionErrorMessage(next.type),
          actionLabel: 'retry_upper'.tr(),
          onAction: () => controller.retryAction(next),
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
              onToggleTheme: () =>
                  ref.read(themeModeProvider.notifier).toggle(),
              onDebugAction: (action) =>
                  _handleDebugAction(context, ref, action),
            ),
            NoticeFilterChips(
              selectedFilter: state.selectedFilter,
              selectedCategory: state.selectedCategory,
              unreadCount: state.unreadCount,
              onSelectFilter: controller.setFilter,
              onSelectCategory: controller.setCategory,
            ),
            const SizedBox(height: AppSpacing.xs),
            Expanded(child: _buildBody(context, state, controller)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    NoticeState state,
    NoticeController controller,
  ) {
    if (state.isLoading) return const NoticeSkeleton();
    if (state.hasLoadError) {
      return NoticeErrorState(onRetry: controller.loadNotices);
    }

    return RefreshIndicator(
      onRefresh: () => controller.loadNotices(isRefresh: true),
      child: (state.isCompletelyEmpty || state.isFilteredEmpty)
          ? LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: constraints.maxHeight,
                  child: NoticeEmptyState(
                    isUnreadFilterEmpty: state.isFilteredEmpty,
                  ),
                ),
              ),
            )
          : _NoticeListView(
              state: state,
              controller: controller,
              onShowSnackBar: (msg, {label, onAction}) => _showSnackBar(
                context,
                msg,
                actionLabel: label,
                onAction: onAction,
              ),
            ),
    );
  }

  String _actionErrorMessage(NoticeActionType type) => switch (type) {
    NoticeActionType.markRead => 'save_failed_mark_read'.tr(),
    NoticeActionType.markUnread => 'save_failed_mark_unread'.tr(),
    NoticeActionType.markAllRead => 'save_failed_mark_all'.tr(),
  };

  void _showSnackBar(
    BuildContext context,
    String message, {
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          duration: AppConstants.snackbarDuration,
          content: Text(message),
          action: (actionLabel != null && onAction != null)
              ? SnackBarAction(label: actionLabel, onPressed: onAction)
              : null,
        ),
      );
  }

  Future<void> _handleDebugAction(
    BuildContext context,
    WidgetRef ref,
    MockDebugAction action,
  ) async {
    final config = ref.read(mockApiConfigProvider);
    switch (action) {
      case MockDebugAction.toggleDelay:
        config.responseDelay =
            config.responseDelay == AppConstants.verificationApiDelay
            ? AppConstants.demoApiDelay
            : AppConstants.verificationApiDelay;
        (context as Element).markNeedsBuild();
      case MockDebugAction.failNextLoad:
        config.failNextLoad = true;
        _showSnackBar(context, 'debug_scheduled_message'.tr());
      case MockDebugAction.failNextSave:
        config.failNextSave = true;
        _showSnackBar(context, 'debug_scheduled_message'.tr());
      case MockDebugAction.emptyNextLoad:
        config.returnEmptyNextLoad = true;
        _showSnackBar(context, 'debug_scheduled_message'.tr());
      case MockDebugAction.resetReadStates:
        await ref.read(localStorageProvider).clearReadStates();
        ref.read(dioClientProvider).resetMockState();
        if (context.mounted) _showSnackBar(context, 'debug_reset_done'.tr());
        await ref.read(noticeControllerProvider.notifier).loadNotices();
    }
  }
}

class _NoticeListView extends StatelessWidget {
  const _NoticeListView({
    required this.state,
    required this.controller,
    required this.onShowSnackBar,
  });

  final NoticeState state;
  final NoticeController controller;
  final void Function(String message, {String? label, VoidCallback? onAction})
  onShowSnackBar;

  @override
  Widget build(BuildContext context) {
    final notices = state.filteredNotices;
    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.xs,
        AppSpacing.md,
        AppSpacing.xl,
      ),
      itemCount: notices.length,
      separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
      itemBuilder: (context, index) {
        final notice = notices[index];
        return NoticeCard(
          notice: notice,
          isExpanded: state.expandedNoticeId == notice.id,
          isPending:
              state.pendingNoticeIds.contains(notice.id) || state.isBulkMarking,
          onTap: () => controller.toggleNotice(notice.id),
          onSwipeToggleRead: () {
            final nextRead = !notice.isRead;
            controller.setReadState(notice.id, isRead: nextRead);
            onShowSnackBar(
              nextRead ? 'marked_as_read'.tr() : 'marked_as_unread'.tr(),
              label: 'undo'.tr(),
              onAction: () =>
                  controller.setReadState(notice.id, isRead: !nextRead),
            );
          },
          onAttachmentTap: (url) => onShowSnackBar(
            'attachment_opened_message'.tr(namedArgs: {'url': url}),
          ),
        );
      },
    );
  }
}
