import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';

part 'notice_state.freezed.dart';

/// Identifies which optimistic mutation failed so the UI can show a friendly Retry snackbar.
enum NoticeActionType { markRead, markUnread, markAllRead }

/// Represents a failed optimistic write operation.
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

  List<Notice> get filteredNotices {
    return notices.where((notice) {
      if (selectedFilter == NoticeFilter.unread && notice.isRead) {
        return false;
      }
      if (selectedCategory != null && notice.category != selectedCategory) {
        return false;
      }
      return true;
    }).toList();
  }

  bool get isCompletelyEmpty => !isLoading && !hasLoadError && notices.isEmpty;

  bool get isFilteredEmpty =>
      !isLoading &&
      !hasLoadError &&
      notices.isNotEmpty &&
      filteredNotices.isEmpty;
}
