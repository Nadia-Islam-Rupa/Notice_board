import 'dart:convert';
import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:notice_board/core/error/app_exception.dart';
import 'package:notice_board/core/localization/localization_config.dart';
import 'package:notice_board/core/storage/local_storage_provider.dart';
import 'package:notice_board/core/theme/app_theme.dart';
import 'package:notice_board/features/notices/domain/entities/notice.dart';
import 'package:notice_board/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_board/features/notices/presentation/providers/notice_dependencies.dart';
import 'package:notice_board/features/notices/presentation/screens/notices_screen.dart';
import 'package:notice_board/features/notices/presentation/widgets/notice_skeleton.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockNoticeRepository extends Mock implements NoticeRepository {}

class _FileAssetLoader extends AssetLoader {
  const _FileAssetLoader();

  @override
  Future<Map<String, dynamic>?> load(String path, Locale locale) async {
    final tag = '${locale.languageCode}-${locale.countryCode}';
    final content = File('$path/$tag.json').readAsStringSync();
    return jsonDecode(content) as Map<String, dynamic>;
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockNoticeRepository mockRepository;
  late SharedPreferences prefs;

  final serverTime = DateTime(2026, 12, 11, 18, 0);
  final sampleNotices = [
    Notice(
      id: 'n_001',
      category: NoticeCategory.classes,
      titleEn: 'Class rescheduled',
      titleBn: 'ক্লাসের সময় পরিবর্তন',
      bodyEn: 'Tomorrow Math class moves to 5 PM.',
      bodyBn: 'আগামীকাল গণিত ক্লাস ৫টায় হবে।',
      publishedAt: DateTime(2026, 12, 11, 16, 0),
      isRead: false,
    ),
    Notice(
      id: 'n_002',
      category: NoticeCategory.exams,
      titleEn: 'Exam reminder',
      titleBn: 'পরীক্ষার অনুস্মারক',
      bodyEn: 'Model Test 2 starts tomorrow at 10 AM.',
      bodyBn: 'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায়।',
      publishedAt: DateTime(2026, 12, 11, 12, 0),
      isRead: true,
      attachmentUrl: 'https://notice101.edu/exams/model-test-2',
    ),
  ];

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    mockRepository = MockNoticeRepository();
  });

  Widget buildTestApp() {
    return EasyLocalization(
      supportedLocales: LocalizationConfig.supportedLocales,
      path: 'assets/translations',
      fallbackLocale: LocalizationConfig.fallbackLocale,
      startLocale: LocalizationConfig.english,
      assetLoader: const _FileAssetLoader(),
      child: ProviderScope(
        overrides: [
          sharedPreferencesProvider.overrideWithValue(prefs),
          noticeRepositoryProvider.overrideWithValue(mockRepository),
        ],
        child: Builder(
          builder: (context) => MaterialApp(
            theme: AppTheme.light(),
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            home: const NoticesScreen(),
          ),
        ),
      ),
    );
  }

  testWidgets(
    'renders loading skeleton then notices list, filters, localizes, and expands in place',
    (tester) async {
      when(() => mockRepository.getNotices()).thenAnswer((_) async {
        await Future<void>.delayed(const Duration(milliseconds: 50));
        return (serverTime: serverTime, notices: sampleNotices);
      });
      when(
        () => mockRepository.markNoticeRead('n_001'),
      ).thenAnswer((_) async {});

      await tester.pumpWidget(buildTestApp());
      await tester.pump();

      expect(find.byType(NoticeSkeleton), findsOneWidget);

      await tester.pumpAndSettle();

      expect(find.text('Class rescheduled'), findsOneWidget);
      expect(find.text('Exam reminder'), findsOneWidget);
      expect(find.text('New'), findsOneWidget);

      // Filter to Unread only -> Exam reminder (read) disappears.
      await tester.tap(find.text('Unread (1)'));
      await tester.pumpAndSettle();
      expect(find.text('Class rescheduled'), findsOneWidget);
      expect(find.text('Exam reminder'), findsNothing);

      // Switch back to All.
      await tester.tap(find.text('All'));
      await tester.pumpAndSettle();

      // Switch language to Bangla and verify filter chips, digits & notice text localize.
      await tester.tap(find.text('বাং'));
      await tester.pumpAndSettle();
      expect(find.text('সবগুলো'), findsOneWidget);
      expect(find.text('অপঠিত (1)'), findsOneWidget);
      expect(find.text('পরীক্ষা'), findsOneWidget);
      expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);

      // Switch back to English before tapping notice.
      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();

      // Tap unread notice to expand in place and mark read.
      await tester.tap(find.text('Class rescheduled'));
      await tester.pumpAndSettle();

      expect(find.text('Tomorrow Math class moves to 5 PM.'), findsOneWidget);
      verify(() => mockRepository.markNoticeRead('n_001')).called(1);
      expect(find.text('New'), findsNothing);
    },
  );

  testWidgets('renders error state and retries on button tap', (tester) async {
    when(() => mockRepository.getNotices()).thenAnswer((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      throw const NetworkException('No connection');
    });

    await tester.pumpWidget(buildTestApp());
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
      if (find.text("Couldn't load notices").evaluate().isNotEmpty) {
        break;
      }
    }
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    when(
      () => mockRepository.getNotices(),
    ).thenAnswer((_) async => (serverTime: serverTime, notices: sampleNotices));
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Class rescheduled'), findsOneWidget);
  });

  testWidgets('renders empty state when repository returns no notices', (
    tester,
  ) async {
    when(() => mockRepository.getNotices()).thenAnswer((_) async {
      await Future<void>.delayed(const Duration(milliseconds: 20));
      return (serverTime: serverTime, notices: <Notice>[]);
    });

    await tester.pumpWidget(buildTestApp());
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 50));
      if (find.text('No notices yet').evaluate().isNotEmpty) {
        break;
      }
    }
    await tester.pumpAndSettle();

    expect(find.text('No notices yet'), findsOneWidget);
  });
}
