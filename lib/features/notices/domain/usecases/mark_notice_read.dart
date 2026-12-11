import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

/// Marks a single notice as read (or unread for undo/swipe actions).
class MarkNoticeRead {
  const MarkNoticeRead(this._repository);

  final NoticeRepository _repository;

  Future<void> call(String id, {bool isRead = true}) {
    return isRead
        ? _repository.markNoticeRead(id)
        : _repository.markNoticeUnread(id);
  }
}
