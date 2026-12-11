import 'package:flutter/material.dart';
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

/// Singleton configuration for the Mock API (delay + one-shot debug switches).
final mockApiConfigProvider = Provider<MockApiConfig>((ref) {
  return MockApiConfig();
});

/// Dio client wired with [MockNoticeInterceptor].
final dioClientProvider = Provider<DioClient>((ref) {
  final config = ref.watch(mockApiConfigProvider);
  return DioClient(config: config);
});

final noticeRemoteDataSourceProvider = Provider<NoticeRemoteDataSource>((ref) {
  final client = ref.watch(dioClientProvider);
  return NoticeRemoteDataSourceImpl(client.dio);
});

final noticeLocalDataSourceProvider = Provider<NoticeLocalDataSource>((ref) {
  final storage = ref.watch(localStorageProvider);
  return NoticeLocalDataSourceImpl(storage);
});

final noticeRepositoryProvider = Provider<NoticeRepository>((ref) {
  return NoticeRepositoryImpl(
    remoteDataSource: ref.watch(noticeRemoteDataSourceProvider),
    localDataSource: ref.watch(noticeLocalDataSourceProvider),
  );
});

final getNoticesUseCaseProvider = Provider<GetNotices>((ref) {
  return GetNotices(ref.watch(noticeRepositoryProvider));
});

final markNoticeReadUseCaseProvider = Provider<MarkNoticeRead>((ref) {
  return MarkNoticeRead(ref.watch(noticeRepositoryProvider));
});

final markAllReadUseCaseProvider = Provider<MarkAllRead>((ref) {
  return MarkAllRead(ref.watch(noticeRepositoryProvider));
});

/// Manages and persists light/dark [ThemeMode].
class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    return ref.read(localStorageProvider).getThemeMode();
  }

  Future<void> toggle() async {
    final next = state == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    state = next;
    await ref.read(localStorageProvider).saveThemeMode(next);
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
