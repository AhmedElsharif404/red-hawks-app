import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:uuid/uuid.dart';

import '../auth/token_manager.dart';

class AuthInterceptor extends QueuedInterceptor {
  AuthInterceptor({required this._dio, required this._tokenManager});

  final Dio _dio;
  final TokenManager _tokenManager;
  final Uuid _uuid = const Uuid();
  String? _clientVersion;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final token = await _tokenManager.accessToken();
    if (token != null) options.headers['Authorization'] = 'Bearer $token';
    options.headers['X-Correlation-Id'] = _uuid.v4();
    options.headers['X-Client-Version'] = await _version();
    options.headers['Accept'] = 'application/json';
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final alreadyRetried = err.requestOptions.extra['authRetried'] == true;
    if (err.response?.statusCode != 401 || alreadyRetried) {
      handler.next(err);
      return;
    }
    final token = await _tokenManager.accessToken(forceRefresh: true);
    if (token == null) {
      handler.next(err);
      return;
    }
    final request = err.requestOptions;
    request.extra['authRetried'] = true;
    request.headers['Authorization'] = 'Bearer $token';
    try {
      handler.resolve(await _dio.fetch<Object?>(request));
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  Future<String> _version() async {
    final cached = _clientVersion;
    if (cached != null) return cached;
    final package = await PackageInfo.fromPlatform();
    return _clientVersion = '${package.version}+${package.buildNumber}';
  }
}
