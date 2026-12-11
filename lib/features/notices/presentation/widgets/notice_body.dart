import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_provider.dart';
import 'package:notice_board/features/notices/presentation/state/notice_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_empty_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_error_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_skeleton.dart';

/// Renders the main notice list, loading skeletons, empty state, or error state.
class NoticeBody extends StatelessWidget {
  const NoticeBody({super.key, required this.state, required this.controller});

  final NoticeState state;
  final NoticeController controller;

  @override
  Widget build(BuildContext context) {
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
          : _buildListView(context),
    );
  }

  Widget _buildListView(BuildContext context) {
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
            _showSnackBar(
              context,
              nextRead ? 'marked_as_read'.tr() : 'marked_as_unread'.tr(),
              actionLabel: 'undo'.tr(),
              onAction: () =>
                  controller.setReadState(notice.id, isRead: !nextRead),
            );
          },
          onAttachmentTap: (url) => _showSnackBar(
            context,
            'attachment_opened_message'.tr(namedArgs: {'url': url}),
          ),
        );
      },
    );
  }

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
}
