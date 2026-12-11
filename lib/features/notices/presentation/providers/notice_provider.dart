import 'package:notice_board/app/providers/app_providers.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/presentation/state/notice_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_provider.g.dart';

/// Manages the notice list, filters, in-place expansion, and optimistic updates.
@riverpod
class NoticeController extends _$NoticeController {
  bool _disposed = false;
  int _errorSequence = 0;

  @override
  NoticeState build() {
    _disposed = false;
    ref.onDispose(() => _disposed = true);
    Future.microtask(loadNotices);
    return const NoticeState(isLoading: true);
  }

  /// Loads notices from the repository (initial load or pull-to-refresh).
  Future<void> loadNotices({bool isRefresh = false}) async {
    if (isRefresh && state.isRefreshing) return;
    if (!isRefresh && state.isLoading && state.notices.isNotEmpty) return;

    state = state.copyWith(
      isLoading: !isRefresh && state.notices.isEmpty,
      isRefreshing: isRefresh,
      hasLoadError: false,
    );

    try {
      final notices = await ref.read(getNoticesUseCaseProvider)();
      if (_disposed) return;
      state = state.copyWith(
        notices: notices,
        isLoading: false,
        isRefreshing: false,
        hasLoadError: false,
      );
    } catch (_) {
      if (_disposed) return;
      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        hasLoadError: state.notices.isEmpty,
      );
    }
  }

  void setFilter(NoticeFilter filter) {
    if (state.selectedFilter == filter) return;
    state = state.copyWith(selectedFilter: filter, expandedNoticeId: null);
  }

  void setCategory(NoticeCategory? category) {
    final nextCategory = state.selectedCategory == category ? null : category;
    state = state.copyWith(
      selectedCategory: nextCategory,
      expandedNoticeId: null,
    );
  }

  /// Expands or collapses a notice in place, marking unread notices as read immediately.
  Future<void> toggleNotice(String noticeId) async {
    final isCurrentlyExpanded = state.expandedNoticeId == noticeId;
    state = state.copyWith(
      expandedNoticeId: isCurrentlyExpanded ? null : noticeId,
    );

    if (isCurrentlyExpanded) return;

    final index = state.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final notice = state.notices[index];
    if (!notice.isRead) {
      await setReadState(noticeId, isRead: true);
    }
  }

  /// Optimistically updates a single notice's read status and rolls back on failure.
  Future<void> setReadState(String noticeId, {required bool isRead}) async {
    if (state.isBulkMarking || state.pendingNoticeIds.contains(noticeId)) {
      return;
    }

    final index = state.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final targetNotice = state.notices[index];
    if (targetNotice.isRead == isRead) return;

    final previousReadState = targetNotice.isRead;
    final updatedNotices = [
      for (final item in state.notices)
        if (item.id == noticeId) item.copyWith(isRead: isRead) else item,
    ];

    state = state.copyWith(
      notices: updatedNotices,
      pendingNoticeIds: {...state.pendingNoticeIds, noticeId},
      actionError: null,
    );

    try {
      await ref.read(markNoticeReadUseCaseProvider)(noticeId, isRead: isRead);
      if (_disposed) return;
      final remainingPending = Set<String>.from(state.pendingNoticeIds)
        ..remove(noticeId);
      state = state.copyWith(pendingNoticeIds: remainingPending);
    } catch (_) {
      if (_disposed) return;
      final rolledBack = [
        for (final item in state.notices)
          if (item.id == noticeId)
            item.copyWith(isRead: previousReadState)
          else
            item,
      ];
      final remainingPending = Set<String>.from(state.pendingNoticeIds)
        ..remove(noticeId);
      state = state.copyWith(
        notices: rolledBack,
        pendingNoticeIds: remainingPending,
        actionError: NoticeActionError(
          type: isRead
              ? NoticeActionType.markRead
              : NoticeActionType.markUnread,
          noticeId: noticeId,
          sequence: ++_errorSequence,
        ),
      );
    }
  }

  /// Optimistically marks every notice as read and rolls back all changes on failure.
  Future<void> markAllRead() async {
    if (state.isBulkMarking || state.unreadCount == 0) return;

    final previousNotices = state.notices;
    final optimisticNotices = [
      for (final item in state.notices) item.copyWith(isRead: true),
    ];

    state = state.copyWith(
      notices: optimisticNotices,
      isBulkMarking: true,
      actionError: null,
    );

    try {
      await ref.read(markAllReadUseCaseProvider)();
      if (_disposed) return;
      state = state.copyWith(isBulkMarking: false);
    } catch (_) {
      if (_disposed) return;
      state = state.copyWith(
        notices: previousNotices,
        isBulkMarking: false,
        actionError: NoticeActionError(
          type: NoticeActionType.markAllRead,
          sequence: ++_errorSequence,
        ),
      );
    }
  }

  /// Retries the failed optimistic action from the snackbar.
  Future<void> retryAction(NoticeActionError error) async {
    switch (error.type) {
      case NoticeActionType.markRead:
        if (error.noticeId != null) {
          await setReadState(error.noticeId!, isRead: true);
        }
      case NoticeActionType.markUnread:
        if (error.noticeId != null) {
          await setReadState(error.noticeId!, isRead: false);
        }
      case NoticeActionType.markAllRead:
        await markAllRead();
    }
  }
}
