import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notice_board/core/error/app_exception.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_dependencies.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_provider.dart';
import 'package:notice_board/features/notices/presentation/state/notice_state.dart';

class MockNoticeRepository extends Mock implements NoticeRepository {}

void main() {
  late MockNoticeRepository mockRepository;

  final serverTime = DateTime(2026, 12, 11, 18, 0);
  final sampleNotices = [
    Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Math class moves to 5 PM.',
      bodyBn: 'গণিত ক্লাস ৫টায় হবে।',
      publishedAt: DateTime(2026, 12, 11, 9, 45),
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: NoticeCategory.exams,
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2 tomorrow.',
      bodyBn: 'মডেল টেস্ট ২ আগামীকাল।',
      publishedAt: DateTime(2026, 12, 11, 16, 0),
      isRead: false,
    ),
    Notice(
      id: 'n_003',
      category: NoticeCategory.general,
      titleEn: 'Holiday notice',
      titleBn: 'ছুটির বিজ্ঞপ্তি',
      bodyEn: 'Closed on Monday.',
      bodyBn: 'সোমবার বন্ধ।',
      publishedAt: DateTime(2026, 12, 11, 11, 59),
      isRead: true,
    ),
  ];

  NoticeFeed sampleFeed([List<Notice>? list]) =>
      (serverTime: serverTime, notices: list ?? sampleNotices);

  ProviderContainer createContainer() {
    final container = ProviderContainer(
      overrides: [noticeRepositoryProvider.overrideWithValue(mockRepository)],
    );
    container.listen(noticeControllerProvider, (_, _) {});
    addTearDown(container.dispose);
    return container;
  }

  setUp(() {
    mockRepository = MockNoticeRepository();
  });

  group('NoticeController', () {
    test('starts in loading state and loads notices successfully', () async {
      when(
        () => mockRepository.getNotices(),
      ).thenAnswer((_) async => sampleFeed());

      final container = createContainer();
      final initialState = container.read(noticeControllerProvider);
      expect(initialState.isLoading, isTrue);

      await Future<void>.delayed(Duration.zero);

      final loaded = container.read(noticeControllerProvider);
      expect(loaded.isLoading, isFalse);
      expect(loaded.hasLoadError, isFalse);
      expect(loaded.notices, hasLength(3));
      expect(loaded.unreadCount, 2);
    });

    test('sets empty state when repository returns empty list', () async {
      when(
        () => mockRepository.getNotices(),
      ).thenAnswer((_) async => sampleFeed([]));

      final container = createContainer();
      await Future<void>.delayed(Duration.zero);

      final state = container.read(noticeControllerProvider);
      expect(state.isCompletelyEmpty, isTrue);
      expect(state.unreadCount, 0);
    });

    test('sets error state when initial load fails', () async {
      when(
        () => mockRepository.getNotices(),
      ).thenThrow(const NetworkException('Load failed'));

      final container = createContainer();
      await Future<void>.delayed(Duration.zero);

      final state = container.read(noticeControllerProvider);
      expect(state.isLoading, isFalse);
      expect(state.hasLoadError, isTrue);
    });

    test(
      'keeps expanded notice visible in Unread filter and clears category on All',
      () async {
        when(
          () => mockRepository.getNotices(),
        ).thenAnswer((_) async => sampleFeed());
        when(
          () => mockRepository.markNoticeRead('n_001'),
        ).thenAnswer((_) async {});

        final container = createContainer();
        await Future<void>.delayed(Duration.zero);

        final controller = container.read(noticeControllerProvider.notifier);
        controller.setFilter(NoticeFilter.unread);
        await controller.toggleNotice('n_001');

        final expandedInUnread = container.read(noticeControllerProvider);
        expect(
          expandedInUnread.filteredNotices.map((n) => n.id),
          contains('n_001'),
        );

        controller.setCategory(NoticeCategory.exams);
        expect(
          container.read(noticeControllerProvider).selectedCategory,
          NoticeCategory.exams,
        );

        controller.setFilter(NoticeFilter.all);
        expect(
          container.read(noticeControllerProvider).selectedCategory,
          isNull,
        );
      },
    );

    test(
      'optimistically marks read on expand and rolls back with retry on failure',
      () async {
        when(
          () => mockRepository.getNotices(),
        ).thenAnswer((_) async => sampleFeed());
        when(() => mockRepository.markNoticeRead('n_001')).thenAnswer((
          _,
        ) async {
          await Future<void>.delayed(const Duration(milliseconds: 10));
          throw const NetworkException('Save failed');
        });

        final container = createContainer();
        await Future<void>.delayed(Duration.zero);

        final controller = container.read(noticeControllerProvider.notifier);
        final future = controller.toggleNotice('n_001');

        final optimistic = container.read(noticeControllerProvider);
        expect(optimistic.expandedNoticeId, 'n_001');
        expect(optimistic.unreadCount, 1);

        await future;

        final rolledBack = container.read(noticeControllerProvider);
        expect(
          rolledBack.notices.firstWhere((n) => n.id == 'n_001').isRead,
          isFalse,
        );
        expect(rolledBack.unreadCount, 2);
        expect(rolledBack.actionError?.type, NoticeActionType.markRead);
        expect(rolledBack.actionError?.noticeId, 'n_001');

        when(
          () => mockRepository.markNoticeRead('n_001'),
        ).thenAnswer((_) async {});
        await controller.retryAction(rolledBack.actionError!);

        final afterRetry = container.read(noticeControllerProvider);
        expect(
          afterRetry.notices.firstWhere((n) => n.id == 'n_001').isRead,
          isTrue,
        );
        expect(afterRetry.unreadCount, 1);
      },
    );

    test(
      'markAllRead updates optimistically and rolls back on failure',
      () async {
        when(
          () => mockRepository.getNotices(),
        ).thenAnswer((_) async => sampleFeed());
        when(
          () => mockRepository.markAllRead(),
        ).thenThrow(const NetworkException('Bulk save failed'));

        final container = createContainer();
        await Future<void>.delayed(Duration.zero);

        final controller = container.read(noticeControllerProvider.notifier);
        await controller.markAllRead();

        final rolledBack = container.read(noticeControllerProvider);
        expect(rolledBack.unreadCount, 2);
        expect(rolledBack.actionError?.type, NoticeActionType.markAllRead);
      },
    );
  });
}
