import 'package:flutter/foundation.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice_board/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';

/// Repository implementation that merges remote notices with local read-state overrides,
/// sorts newest-first, and isolates local persistence errors from remote success.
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
  Future<NoticeFeed> getNotices({bool unreadOnly = false}) async {
    final remoteResponse = await _remote.getNotices(unreadOnly: unreadOnly);
    final savedStates = _local.getSavedReadStates();

    final notices = remoteResponse.notices.map((model) {
      _knownNoticeIds.add(model.id);
      final persistedRead = savedStates[model.id];
      return model.toDomain(
        isReadOverride: persistedRead,
        referenceTime: remoteResponse.serverTime,
      );
    }).toList()..sort((a, b) => b.publishedAt.compareTo(a.publishedAt));

    final filtered = unreadOnly
        ? notices.where((notice) => !notice.isRead).toList()
        : notices;
    return (serverTime: remoteResponse.serverTime, notices: filtered);
  }

  @override
  Future<void> markNoticeRead(String id) async {
    await _remote.markNoticeRead(id);
    _knownNoticeIds.add(id);
    await _persistSafely(() => _local.saveReadState(id, true));
  }

  @override
  Future<void> markNoticeUnread(String id) async {
    await _remote.markNoticeUnread(id);
    _knownNoticeIds.add(id);
    await _persistSafely(() => _local.saveReadState(id, false));
  }

  @override
  Future<int> markAllRead() async {
    final updatedCount = await _remote.markAllRead();
    await _persistSafely(() async {
      final mergedStates = Map<String, bool>.from(_local.getSavedReadStates());
      for (final id in _knownNoticeIds) {
        mergedStates[id] = true;
      }
      await _local.saveAllReadStates(mergedStates);
    });
    return updatedCount;
  }

  /// Local persistence failures should not roll back a succeeded remote mutation.
  Future<void> _persistSafely(Future<void> Function() action) async {
    try {
      await action();
    } catch (e, st) {
      debugPrint('Local read-state persistence failed: $e\n$st');
    }
  }
}
