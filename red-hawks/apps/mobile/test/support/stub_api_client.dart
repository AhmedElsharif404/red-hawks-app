import 'package:dio/dio.dart';
import 'package:red_hawks_mobile/core/network/api_client.dart';

class StubApiClient implements ApiClient {
  StubApiClient({
    this.getResponse = const <String, Object?>{},
    this.postResponse = const <String, Object?>{},
    this.events = const <SseEvent>[],
  });

  final Map<String, Object?> getResponse;
  final Map<String, Object?> postResponse;
  final List<SseEvent> events;

  @override
  Future<Map<String, Object?>> getJson(
    String path, {
    Map<String, Object?>? query,
    Options? options,
  }) async => getResponse;

  @override
  Future<Map<String, Object?>> postJson(
    String path, {
    Object? body,
    Map<String, Object?>? query,
    Options? options,
  }) async => postResponse;

  @override
  Future<Map<String, Object?>> putJson(
    String path, {
    Object? body,
    Options? options,
  }) async => const <String, Object?>{};

  @override
  Future<Map<String, Object?>> patchJson(
    String path, {
    Object? body,
    Options? options,
  }) async => const <String, Object?>{};

  @override
  Future<void> putEmpty(String path, {Object? body, Options? options}) async {}

  @override
  Stream<SseEvent> stream(String path, {Map<String, Object?>? query}) =>
      Stream<SseEvent>.fromIterable(events);
}
