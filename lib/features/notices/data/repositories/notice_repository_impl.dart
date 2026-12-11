import 'package:notice_board/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice_board/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

/// Repository implementation that merges remote notices with local read-state overrides.
class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl({
    required NoticeRemoteDataSource remoteDataSource,
    required NoticeLocalDataSource localDataSource,
  }) : _remote = remoteDataSource,
       _local = localDataSource;

  final NoticeRemoteDataSource _remote;
  final NoticeLocalDataSource _local;
  final Set<String> _knownNoticeIds = <String>{};

  @override
  Future<List<Notice>> getNotices({bool unreadOnly = false}) async {
    final models = await _remote.getNotices(unreadOnly: unreadOnly);
    final savedStates = _local.getSavedReadStates();

    final notices = models.map((model) {
      _knownNoticeIds.add(model.id);
      final persistedRead = savedStates[model.id];
      return model.toDomain(isReadOverride: persistedRead);
    }).toList();

    if (unreadOnly) {
      return notices.where((notice) => !notice.isRead).toList();
    }
    return notices;
  }

  @override
  Future<void> markNoticeRead(String id) async {
    await _remote.markNoticeRead(id);
    _knownNoticeIds.add(id);
    await _local.saveReadState(id, true);
  }

  @override
  Future<void> markNoticeUnread(String id) async {
    await _remote.markNoticeUnread(id);
    _knownNoticeIds.add(id);
    await _local.saveReadState(id, false);
  }

  @override
  Future<int> markAllRead() async {
    final updatedCount = await _remote.markAllRead();
    final mergedStates = Map<String, bool>.from(_local.getSavedReadStates());
    for (final id in _knownNoticeIds) {
      mergedStates[id] = true;
    }
    await _local.saveAllReadStates(mergedStates);
    return updatedCount;
  }
}
