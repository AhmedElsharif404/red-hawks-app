import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/token_manager.dart';
import '../config/app_config.dart';
import 'api_exception.dart';
import 'auth_interceptor.dart';

final dioProvider = Provider<Dio>((ref) {
  final config = ref.watch(appConfigProvider);
  final base = config.apiBaseUri.toString().replaceFirst(RegExp(r'/+$'), '');
  final dio = Dio(
    BaseOptions(
      baseUrl: '$base/',
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      responseType: ResponseType.json,
      contentType: Headers.jsonContentType,
      validateStatus: (status) =>
          status != null && status >= 200 && status < 300,
    ),
  );
  dio.interceptors.add(
    AuthInterceptor(dio: dio, tokenManager: ref.watch(tokenManagerProvider)),
  );
  return dio;
});

final apiClientProvider = Provider<ApiClient>(
  (ref) => DioApiClient(ref.watch(dioProvider)),
);

abstract interface class ApiClient {
  Future<Map<String, Object?>> getJson(
    String path, {
    Map<String, Object?>? query,
    Options? options,
  });
  Future<Map<String, Object?>> postJson(
    String path, {
    Object? body,
    Map<String, Object?>? query,
    Options? options,
  });
  Future<Map<String, Object?>> putJson(
    String path, {
    Object? body,
    Options? options,
  });
  Future<Map<String, Object?>> patchJson(
    String path, {
    Object? body,
    Options? options,
  });
  Future<void> putEmpty(String path, {Object? body, Options? options});
  Stream<SseEvent> stream(String path, {Map<String, Object?>? query});
}

class DioApiClient implements ApiClient {
  DioApiClient(this._dio);
  final Dio _dio;

  @override
  Future<Map<String, Object?>> getJson(
    String path, {
    Map<String, Object?>? query,
    Options? options,
  }) => _json(
    () => _dio.get<Object?>(path, queryParameters: query, options: options),
  );

  @override
  Future<Map<String, Object?>> postJson(
    String path, {
    Object? body,
    Map<String, Object?>? query,
    Options? options,
  }) => _json(
    () => _dio.post<Object?>(
      path,
      data: body,
      queryParameters: query,
      options: options,
    ),
  );

  @override
  Future<Map<String, Object?>> putJson(
    String path, {
    Object? body,
    Options? options,
  }) => _json(() => _dio.put<Object?>(path, data: body, options: options));

  @override
  Future<Map<String, Object?>> patchJson(
    String path, {
    Object? body,
    Options? options,
  }) => _json(() => _dio.patch<Object?>(path, data: body, options: options));

  @override
  Future<void> putEmpty(String path, {Object? body, Options? options}) async {
    try {
      await _dio.put<void>(path, data: body, options: options);
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  @override
  Stream<SseEvent> stream(String path, {Map<String, Object?>? query}) async* {
    try {
      final response = await _dio.get<ResponseBody>(
        path,
        queryParameters: query,
        options: Options(
          responseType: ResponseType.stream,
          headers: const <String, String>{'Accept': 'text/event-stream'},
          receiveTimeout: const Duration(minutes: 2),
        ),
      );
      final body = response.data;
      if (body == null) {
        throw const ApiException(
          code: 'EMPTY_STREAM',
          message: 'The answer stream was empty.',
        );
      }
      var eventName = 'message';
      var id = '';
      final data = <String>[];
      await for (final line
          in utf8.decoder.bind(body.stream).transform(const LineSplitter())) {
        if (line.isEmpty) {
          if (data.isNotEmpty) {
            yield SseEvent(event: eventName, id: id, data: data.join('\n'));
          }
          eventName = 'message';
          id = '';
          data.clear();
        } else if (line.startsWith('event:')) {
          eventName = line.substring(6).trim();
        } else if (line.startsWith('id:')) {
          id = line.substring(3).trim();
        } else if (line.startsWith('data:')) {
          data.add(line.substring(5).trimLeft());
        }
      }
      if (data.isNotEmpty) {
        yield SseEvent(event: eventName, id: id, data: data.join('\n'));
      }
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }

  Future<Map<String, Object?>> _json(
    Future<Response<Object?>> Function() request,
  ) async {
    try {
      final response = await request();
      final data = response.data;
      if (data == null) return <String, Object?>{};
      if (data is Map<String, Object?>) return data;
      if (data is Map) return Map<String, Object?>.from(data);
      throw const ApiException(
        code: 'INVALID_RESPONSE',
        message: 'Red Hawks received an invalid server response.',
      );
    } on DioException catch (error) {
      throw ApiException.fromDio(error);
    }
  }
}

class SseEvent {
  const SseEvent({required this.event, required this.id, required this.data});
  final String event;
  final String id;
  final String data;
}
