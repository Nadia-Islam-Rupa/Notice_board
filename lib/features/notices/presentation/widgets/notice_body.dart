import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/theme/app_spacing.dart';
import 'package:notice_board/features/notices/presentation/state/notice_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_card.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_empty_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_error_state.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_skeleton.dart';

/// Renders the main notice list, loading skeletons, empty state, or error state.
class NoticeBody extends StatelessWidget {
  const NoticeBody({
    super.key,
    required this.state,
    required this.onRefresh,
    required this.onRetry,
    required this.onToggleNotice,
    required this.onSetReadState,
  });

  final NoticeState state;
  final Future<void> Function() onRefresh;
  final VoidCallback onRetry;
  final ValueChanged<String> onToggleNotice;
  final void Function(String noticeId, {required bool isRead, bool allowQueue})
  onSetReadState;

  @override
  Widget build(BuildContext context) {
    if (state.isLoading) return const NoticeSkeleton();
    if (state.hasLoadError) {
      return NoticeErrorState(onRetry: onRetry);
    }

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: state.isEmptyView
          ? LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: SizedBox(
                  height: constraints.maxHeight,
                  child: NoticeEmptyState(reason: _emptyReason),
                ),
              ),
            )
          : _buildListView(context),
    );
  }

  EmptyStateReason get _emptyReason {
    if (state.isCompletelyEmpty) return EmptyStateReason.noNotices;
    if (state.isUnreadFilterEmpty) return EmptyStateReason.unreadCaughtUp;
    return EmptyStateReason.categoryEmpty;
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
          serverTime: state.serverTime,
          isExpanded: state.expandedNoticeId == notice.id,
          isPending:
              state.pendingNoticeIds.contains(notice.id) || state.isBulkMarking,
          onTap: () => onToggleNotice(notice.id),
          onSwipeToggleRead: () {
            final nextRead = !notice.isRead;
            onSetReadState(notice.id, isRead: nextRead);
            _showSnackBar(
              context,
              nextRead
                  ? context.tr('marked_as_read')
                  : context.tr('marked_as_unread'),
              actionLabel: context.tr('undo'),
              onAction: () => onSetReadState(
                notice.id,
                isRead: !nextRead,
                allowQueue: true,
              ),
            );
          },
          onAttachmentTap: (url) => _showSnackBar(
            context,
            context.tr('attachment_opened_message', namedArgs: {'url': url}),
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
