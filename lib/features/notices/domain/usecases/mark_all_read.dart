import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

/// Marks all notices as read.
class MarkAllRead {
  const MarkAllRead(this._repository);

  final NoticeRepository _repository;

  Future<int> call() {
    return _repository.markAllRead();
  }
}
