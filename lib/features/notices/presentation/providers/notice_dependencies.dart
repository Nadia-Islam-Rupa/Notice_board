import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:notice_board/core/network/dio_client.dart';
import 'package:notice_board/core/network/mock_api_config.dart';
import 'package:notice_board/core/storage/local_storage_provider.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice_board/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_board/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/domain/usecases/get_notices.dart';
import 'package:notice_board/features/notices/domain/usecases/mark_all_read.dart';
import 'package:notice_board/features/notices/domain/usecases/mark_notice_read.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_dependencies.g.dart';

/// Singleton configuration for the Mock API (delay + one-shot debug switches).
@Riverpod(keepAlive: true)
MockApiConfig mockApiConfig(Ref ref) => MockApiConfig();

/// Dio client wired with [MockNoticeInterceptor].
@Riverpod(keepAlive: true)
DioClient dioClient(Ref ref) {
  return DioClient(config: ref.watch(mockApiConfigProvider));
}

@Riverpod(keepAlive: true)
NoticeRemoteDataSource noticeRemoteDataSource(Ref ref) {
  return NoticeRemoteDataSourceImpl(ref.watch(dioClientProvider).dio);
}

@Riverpod(keepAlive: true)
NoticeLocalDataSource noticeLocalDataSource(Ref ref) {
  return NoticeLocalDataSourceImpl(ref.watch(localStorageProvider));
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  return NoticeRepositoryImpl(
    remoteDataSource: ref.watch(noticeRemoteDataSourceProvider),
    localDataSource: ref.watch(noticeLocalDataSourceProvider),
  );
}

@Riverpod(keepAlive: true)
GetNotices getNoticesUseCase(Ref ref) {
  return GetNotices(ref.watch(noticeRepositoryProvider));
}

@Riverpod(keepAlive: true)
MarkNoticeRead markNoticeReadUseCase(Ref ref) {
  return MarkNoticeRead(ref.watch(noticeRepositoryProvider));
}

@Riverpod(keepAlive: true)
MarkAllRead markAllReadUseCase(Ref ref) {
  return MarkAllRead(ref.watch(noticeRepositoryProvider));
}
