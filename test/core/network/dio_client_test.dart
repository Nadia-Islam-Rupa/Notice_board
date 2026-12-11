import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_board/core/network/dio_client.dart';
import 'package:notice_board/core/network/mock_api_config.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

const _sampleNoticesJson = '''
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
    }
  ]
}
''';

void main() {
  group('DioClient', () {
    test('registers PrettyDioLogger before MockNoticeInterceptor', () {
      final client = DioClient(
        config: MockApiConfig(responseDelay: Duration.zero),
        assetLoader: (_) async => _sampleNoticesJson,
        logPrint: (_) {},
      );

      final loggerIndex = client.dio.interceptors.indexWhere(
        (interceptor) => interceptor is PrettyDioLogger,
      );
      final mockIndex = client.dio.interceptors.indexWhere(
        (interceptor) => interceptor is MockNoticeInterceptor,
      );

      expect(loggerIndex, isNot(-1));
      expect(mockIndex, isNot(-1));
      expect(loggerIndex, lessThan(mockIndex));
    });

    test('logs request, response, and error through PrettyDioLogger', () async {
      final logs = <String>[];
      final config = MockApiConfig(responseDelay: Duration.zero);
      final client = DioClient(
        config: config,
        assetLoader: (_) async => _sampleNoticesJson,
        logPrint: (object) => logs.add(object.toString()),
      );

      final response = await client.dio.get<Map<String, dynamic>>('/notices');
      expect(response.statusCode, 200);
      expect(
        logs.any((line) => line.contains('Request') && line.contains('GET')),
        isTrue,
      );
      expect(
        logs.any((line) => line.contains('Response') && line.contains('200')),
        isTrue,
      );

      logs.clear();
      config.failNextLoad = true;
      await expectLater(
        () => client.dio.get<Map<String, dynamic>>('/notices'),
        throwsA(isA<DioException>()),
      );
      expect(logs.any((line) => line.contains('DioError')), isTrue);
    });
  });
}
