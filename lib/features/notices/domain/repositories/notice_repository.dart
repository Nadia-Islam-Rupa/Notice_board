import 'package:notice_board/features/notices/domain/entities/notice.dart';

/// Domain contract for fetching and updating notices.
abstract interface class NoticeRepository {
  Future<NoticeFeed> getNotices({bool unreadOnly = false});

  Future<void> markNoticeRead(String id);

  Future<void> markNoticeUnread(String id);

  Future<int> markAllRead();
}
