import 'package:flutter/foundation.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_dependencies.dart';
import 'package:notice_board/features/notices/presentation/state/notice_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_provider.g.dart';

/// Manages the notice list, filters, in-place expansion, and optimistic updates.
@riverpod
class NoticeController extends _$NoticeController {
  bool _disposed = false;
  bool _isFetching = false;
  int _errorSequence = 0;
  final Map<String, bool> _queuedReadOverrides = <String, bool>{};

  @override
  NoticeState build() {
    _disposed = false;
    ref.onDispose(() => _disposed = true);
    Future.microtask(loadNotices);
    return const NoticeState(isLoading: true);
  }

  /// Loads notices from the repository (initial load, retry, or pull-to-refresh).
  Future<void> loadNotices({bool isRefresh = false}) async {
    if (_isFetching) return;
    _isFetching = true;

    state = state.copyWith(
      isLoading: !isRefresh && state.notices.isEmpty,
      isRefreshing: isRefresh,
      hasLoadError: false,
    );

    try {
      final feed = await ref.read(getNoticesUseCaseProvider)();
      if (_disposed) return;
      state = state.copyWith(
        notices: feed.notices,
        serverTime: feed.serverTime,
        isLoading: false,
        isRefreshing: false,
        hasLoadError: false,
      );
    } catch (e, st) {
      debugPrint('Failed to load notices: $e\n$st');
      if (_disposed) return;
      final hadNotices = state.notices.isNotEmpty;
      state = state.copyWith(
        isLoading: false,
        isRefreshing: false,
        hasLoadError: !hadNotices,
        actionError: hadNotices
            ? NoticeActionError(
                type: NoticeActionType.refresh,
                sequence: ++_errorSequence,
              )
            : state.actionError,
      );
    } finally {
      _isFetching = false;
    }
  }

  /// Clears in-memory notices and triggers a fresh load (used by debug state simulation).
  Future<void> resetAndReload() async {
    if (_isFetching) return;
    state = state.copyWith(
      notices: const [],
      expandedNoticeId: null,
      hasLoadError: false,
      isLoading: true,
    );
    await loadNotices();
  }

  void setFilter(NoticeFilter filter) {
    final clearCategory = filter == NoticeFilter.all;
    if (state.selectedFilter == filter &&
        (!clearCategory || state.selectedCategory == null)) {
      return;
    }
    state = state.copyWith(
      selectedFilter: filter,
      selectedCategory: clearCategory ? null : state.selectedCategory,
      expandedNoticeId: null,
    );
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
  /// When [allowQueue] is true (e.g. Undo), an action while a save is pending is queued
  /// and executed right after the in-flight save completes.
  Future<void> setReadState(
    String noticeId, {
    required bool isRead,
    bool allowQueue = false,
    bool forceRemote = false,
  }) async {
    if (state.isBulkMarking) return;

    if (state.pendingNoticeIds.contains(noticeId)) {
      if (!allowQueue) return;
      _queuedReadOverrides[noticeId] = isRead;
      state = state.copyWith(
        notices: [
          for (final item in state.notices)
            if (item.id == noticeId) item.copyWith(isRead: isRead) else item,
        ],
      );
      return;
    }

    final index = state.notices.indexWhere((n) => n.id == noticeId);
    if (index == -1) return;

    final targetNotice = state.notices[index];
    if (targetNotice.isRead == isRead && !forceRemote) return;

    final previousReadState = forceRemote ? !isRead : targetNotice.isRead;
    state = state.copyWith(
      notices: [
        for (final item in state.notices)
          if (item.id == noticeId) item.copyWith(isRead: isRead) else item,
      ],
      pendingNoticeIds: {...state.pendingNoticeIds, noticeId},
      actionError: null,
    );

    try {
      await ref.read(markNoticeReadUseCaseProvider)(noticeId, isRead: isRead);
      if (_disposed) return;
      final remainingPending = Set<String>.from(state.pendingNoticeIds)
        ..remove(noticeId);
      state = state.copyWith(pendingNoticeIds: remainingPending);

      if (_queuedReadOverrides.containsKey(noticeId)) {
        final queued = _queuedReadOverrides.remove(noticeId)!;
        if (queued != isRead) {
          await setReadState(noticeId, isRead: queued, forceRemote: true);
        }
      }
    } catch (e, st) {
      debugPrint('Failed to update notice $noticeId read=$isRead: $e\n$st');
      _queuedReadOverrides.remove(noticeId);
      if (_disposed) return;
      final remainingPending = Set<String>.from(state.pendingNoticeIds)
        ..remove(noticeId);
      state = state.copyWith(
        notices: [
          for (final item in state.notices)
            if (item.id == noticeId)
              item.copyWith(isRead: previousReadState)
            else
              item,
        ],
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

  /// Optimistically marks every notice as read and rolls back only affected IDs on failure.
  Future<void> markAllRead() async {
    if (state.isBulkMarking ||
        state.pendingNoticeIds.isNotEmpty ||
        state.unreadCount == 0) {
      return;
    }

    final affectedIds = state.notices
        .where((n) => !n.isRead)
        .map((n) => n.id)
        .toSet();

    state = state.copyWith(
      notices: [for (final item in state.notices) item.copyWith(isRead: true)],
      isBulkMarking: true,
      actionError: null,
    );

    try {
      await ref.read(markAllReadUseCaseProvider)();
      if (_disposed) return;
      state = state.copyWith(isBulkMarking: false);
    } catch (e, st) {
      debugPrint('Failed to mark all notices read: $e\n$st');
      if (_disposed) return;
      state = state.copyWith(
        notices: [
          for (final item in state.notices)
            if (affectedIds.contains(item.id))
              item.copyWith(isRead: false)
            else
              item,
        ],
        isBulkMarking: false,
        actionError: NoticeActionError(
          type: NoticeActionType.markAllRead,
          sequence: ++_errorSequence,
        ),
      );
    }
  }

  /// Retries the failed optimistic action or pull-to-refresh from the snackbar.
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
      case NoticeActionType.refresh:
        await loadNotices(isRefresh: true);
    }
  }
}
