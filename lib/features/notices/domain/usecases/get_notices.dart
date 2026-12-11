import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

/// Fetches notices from the repository.
class GetNotices {
  const GetNotices(this._repository);

  final NoticeRepository _repository;

  Future<List<Notice>> call({bool unreadOnly = false}) {
    return _repository.getNotices(unreadOnly: unreadOnly);
  }
}
