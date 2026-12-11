import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/error/app_exception.dart';
import 'package:notice_board/core/network/dio_client.dart';
import 'package:notice_board/core/network/mock_api_config.dart';
import 'package:notice_board/core/storage/local_storage.dart';
import 'package:notice_board/features/notices/data/datasources/notice_local_data_source.dart';
import 'package:notice_board/features/notices/data/datasources/notice_remote_data_source.dart';
import 'package:notice_board/features/notices/data/repositories/notice_repository_impl.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _sampleJson = '''
{
  "notices": [
    {
      "id": "n_001",
      "category": "classes",
      "title_en": "Class rescheduled",
      "title_bn": "ক্লাসের সময় পরিবর্তন",
      "body_en": "Tomorrow's Math class moves from 4 PM to 5 PM.",
      "body_bn": "আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।",
      "published_at": "09:45:00",
      "is_read": false
    },
    {
      "id": "n_002",
      "category": "general",
      "title_en": "Holiday notice",
      "title_bn": "ছুটির বিজ্ঞপ্তি",
      "body_en": "Classes will be off on Monday.",
      "body_bn": "সোমবার ক্লাস বন্ধ থাকবে।",
      "published_at": "11:59:59",
      "is_read": true
    }
  ]
}
''';

void main() {
  late MockApiConfig config;
  late DioClient dioClient;
  late LocalStorage localStorage;
  late NoticeRepositoryImpl repository;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    localStorage = LocalStorage(prefs);

    config = MockApiConfig(responseDelay: Duration.zero);
    dioClient = DioClient(
      config: config,
      assetLoader: (_) async => _sampleJson,
    );

    repository = NoticeRepositoryImpl(
      remoteDataSource: NoticeRemoteDataSourceImpl(dioClient.dio),
      localDataSource: NoticeLocalDataSourceImpl(localStorage),
    );
  });

  group('NoticeRepositoryImpl', () {
    test(
      'fetches all notices sorted newest first and merges local read overrides',
      () async {
        await localStorage.saveReadState('n_001', true);

        final feed = await repository.getNotices();

        expect(feed.notices, hasLength(2));
        expect(feed.notices.first.id, 'n_002');
        expect(feed.notices.last.id, 'n_001');
        expect(feed.notices.last.isRead, isTrue);
      },
    );

    test('fetches only unread notices when unreadOnly is true', () async {
      final feed = await repository.getNotices(unreadOnly: true);

      expect(feed.notices, hasLength(1));
      expect(feed.notices.first.id, 'n_001');
      expect(feed.notices.first.isRead, isFalse);
    });

    test(
      'marks a single notice as read in mock API and local storage',
      () async {
        await repository.markNoticeRead('n_001');

        expect(localStorage.getReadStates()['n_001'], isTrue);
        final feed = await repository.getNotices(unreadOnly: true);
        expect(feed.notices, isEmpty);
      },
    );

    test('marks all notices as read and persists locally', () async {
      await repository.getNotices();
      final updated = await repository.markAllRead();

      expect(updated, 1);
      expect(localStorage.getReadStates()['n_001'], isTrue);
      expect(localStorage.getReadStates()['n_002'], isTrue);
    });

    test(
      'throws NetworkException and does not persist when save fails',
      () async {
        config.failNextSave = true;

        await expectLater(
          () => repository.markNoticeRead('n_001'),
          throwsA(isA<NetworkException>()),
        );
        expect(localStorage.getReadStates().containsKey('n_001'), isFalse);

        // Verify one-shot failure cleared so subsequent call succeeds.
        await repository.markNoticeRead('n_001');
        expect(localStorage.getReadStates()['n_001'], isTrue);
      },
    );

    test('throws NetworkException when load fails once', () async {
      config.failNextLoad = true;

      await expectLater(
        () => repository.getNotices(),
        throwsA(isA<NetworkException>()),
      );

      final feed = await repository.getNotices();
      expect(feed.notices, hasLength(2));
    });

    test('validates JSON asset format', () {
      final decoded = jsonDecode(_sampleJson) as Map<String, dynamic>;
      expect(decoded['notices'], isA<List<dynamic>>());
    });
  });
}
