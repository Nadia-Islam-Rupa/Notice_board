import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';

part 'notice_state.freezed.dart';

/// Identifies which optimistic mutation or refresh failed so the UI can show a friendly Retry snackbar.
enum NoticeActionType { markRead, markUnread, markAllRead, refresh }

/// Represents a failed optimistic write or refresh operation.
@freezed
class NoticeActionError with _$NoticeActionError {
  const factory NoticeActionError({
    required NoticeActionType type,
    required int sequence,
    String? noticeId,
  }) = _NoticeActionError;
}

/// Immutable UI state for the Notices screen.
@freezed
class NoticeState with _$NoticeState {
  const NoticeState._();

  const factory NoticeState({
    @Default([]) List<Notice> notices,
    DateTime? serverTime,
    @Default(true) bool isLoading,
    @Default(false) bool isRefreshing,
    @Default(false) bool hasLoadError,
    @Default(NoticeFilter.all) NoticeFilter selectedFilter,
    NoticeCategory? selectedCategory,
    String? expandedNoticeId,
    @Default(<String>{}) Set<String> pendingNoticeIds,
    @Default(false) bool isBulkMarking,
    NoticeActionError? actionError,
  }) = _NoticeState;

  int get unreadCount => notices.where((n) => !n.isRead).length;

  /// Keeps the currently expanded notice visible in the Unread filter
  /// until collapsed or the filter changes.
  List<Notice> get filteredNotices {
    return notices.where((notice) {
      if (selectedCategory != null && notice.category != selectedCategory) {
        return false;
      }
      if (selectedFilter == NoticeFilter.unread &&
          notice.isRead &&
          notice.id != expandedNoticeId) {
        return false;
      }
      return true;
    }).toList();
  }

  bool get isCompletelyEmpty => !isLoading && !hasLoadError && notices.isEmpty;

  bool get isUnreadFilterEmpty =>
      !isLoading &&
      !hasLoadError &&
      notices.isNotEmpty &&
      selectedFilter == NoticeFilter.unread &&
      filteredNotices.isEmpty;

  bool get isCategoryFilterEmpty =>
      !isLoading &&
      !hasLoadError &&
      notices.isNotEmpty &&
      selectedFilter == NoticeFilter.all &&
      selectedCategory != null &&
      filteredNotices.isEmpty;

  bool get isEmptyView =>
      isCompletelyEmpty || isUnreadFilterEmpty || isCategoryFilterEmpty;

  /// Hides filter chips on initial loading, empty board, or full error screens.
  bool get showFilterChips => !isLoading && !hasLoadError && !isCompletelyEmpty;
}
