import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:notice_board/core/constants/app_constants.dart';
import 'package:notice_board/core/constants/asset_constants.dart';
import 'package:notice_board/core/network/mock_api_config.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

typedef JsonAssetLoader = Future<String> Function(String assetPath);

/// Creates a [Dio] instance wired with [PrettyDioLogger] and [MockNoticeInterceptor].
class DioClient {
  DioClient({
    required MockApiConfig config,
    JsonAssetLoader? assetLoader,
    void Function(Object object)? logPrint,
  }) : _config = config,
       _interceptor = MockNoticeInterceptor(
         config: config,
         assetLoader: assetLoader ?? rootBundle.loadString,
       ) {
    dio =
        Dio(
            BaseOptions(
              baseUrl: 'https://mock.notice101.local',
              connectTimeout: const Duration(seconds: 10),
              receiveTimeout: const Duration(seconds: 10),
            ),
          )
          ..interceptors.addAll([
            PrettyDioLogger(
              requestHeader: true,
              requestBody: true,
              responseHeader: false,
              responseBody: true,
              error: true,
              compact: true,
              maxWidth: 90,
              enabled: kDebugMode,
              logPrint: logPrint ?? (object) => debugPrint(object.toString()),
            ),
            _interceptor,
          ]);
  }

  late final Dio dio;
  final MockApiConfig _config;
  final MockNoticeInterceptor _interceptor;

  MockApiConfig get config => _config;

  /// Clears cached in-memory notices so the next GET reloads from the JSON asset.
  void resetMockState() {
    _interceptor.reset();
  }
}

/// Dio interceptor that serves the local notices JSON and maintains in-memory read flags.
class MockNoticeInterceptor extends Interceptor {
  MockNoticeInterceptor({required this.config, required this.assetLoader});

  final MockApiConfig config;
  final JsonAssetLoader assetLoader;

  List<Map<String, dynamic>>? _inMemoryNotices;

  void reset() {
    _inMemoryNotices = null;
  }

  Future<List<Map<String, dynamic>>> _ensureLoaded() async {
    if (_inMemoryNotices != null) {
      return _inMemoryNotices!;
    }
    final raw = await assetLoader(AssetConstants.noticesJson);
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    final list = (decoded['notices'] as List<dynamic>)
        .map((item) => Map<String, dynamic>.from(item as Map))
        .toList();
    _inMemoryNotices = list;
    return _inMemoryNotices!;
  }

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final path = options.path;
    final method = options.method.toUpperCase();

    if (config.responseDelay > Duration.zero) {
      final delay = method == 'GET'
          ? config.responseDelay
          : AppConstants.mockWriteDelay;
      await Future<void>.delayed(delay);
    }

    if (method == 'GET' && path == '/notices') {
      if (config.consumeFailNextLoad()) {
        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.connectionError,
            message: 'Simulated network failure while loading notices.',
          ),
          true,
        );
      }

      if (config.consumeReturnEmptyNextLoad()) {
        return handler.resolve(
          Response<Map<String, dynamic>>(
            requestOptions: options,
            statusCode: 200,
            data: {
              'server_time': DateTime.now().toUtc().toIso8601String(),
              'notices': <Map<String, dynamic>>[],
            },
          ),
          true,
        );
      }

      final notices = await _ensureLoaded();
      final filter = options.queryParameters['filter'];
      final filtered = filter == 'unread'
          ? notices.where((n) => n['is_read'] == false).toList()
          : notices;

      return handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {
            'server_time': DateTime.now().toUtc().toIso8601String(),
            'notices': filtered
                .map((e) => Map<String, dynamic>.from(e))
                .toList(),
          },
        ),
        true,
      );
    }

    if (method == 'POST' && path == '/notices/read-all') {
      if (config.consumeFailNextSave()) {
        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response<void>(requestOptions: options, statusCode: 500),
            message: 'Simulated failure while marking all notices as read.',
          ),
          true,
        );
      }

      final notices = await _ensureLoaded();
      var updatedCount = 0;
      for (final notice in notices) {
        if (notice['is_read'] != true) {
          notice['is_read'] = true;
          updatedCount++;
        }
      }

      return handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {'updated': updatedCount},
        ),
        true,
      );
    }

    final singleReadMatch = RegExp(
      r'^/notices/([^/]+)/(read|unread)$',
    ).firstMatch(path);
    if (method == 'POST' && singleReadMatch != null) {
      if (config.consumeFailNextSave()) {
        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response<void>(requestOptions: options, statusCode: 500),
            message: 'Simulated failure while updating notice read state.',
          ),
          true,
        );
      }

      final id = singleReadMatch.group(1)!;
      final markAsRead = singleReadMatch.group(2) == 'read';
      final notices = await _ensureLoaded();
      final index = notices.indexWhere((n) => n['id'] == id);
      if (index == -1) {
        return handler.reject(
          DioException(
            requestOptions: options,
            type: DioExceptionType.badResponse,
            response: Response<void>(requestOptions: options, statusCode: 404),
            message: 'Notice $id not found.',
          ),
          true,
        );
      }

      notices[index]['is_read'] = markAsRead;

      return handler.resolve(
        Response<Map<String, dynamic>>(
          requestOptions: options,
          statusCode: 200,
          data: {'id': id, 'is_read': markAsRead},
        ),
        true,
      );
    }

    return handler.reject(
      DioException(
        requestOptions: options,
        type: DioExceptionType.badResponse,
        response: Response<void>(requestOptions: options, statusCode: 404),
        message: 'Unknown mock endpoint: $method $path',
      ),
      true,
    );
  }
}
