import 'package:dio/dio.dart';

class ApiException implements Exception {
  const ApiException({
    required this.code,
    required this.message,
    this.statusCode,
    this.traceId,
    this.fieldErrors = const <String, List<String>>{},
  });

  factory ApiException.fromDio(DioException exception) {
    final response = exception.response;
    final data = response?.data;
    if (data is Map<String, Object?>) {
      final rawErrors = data['errors'];
      final errors = <String, List<String>>{};
      if (rawErrors is Map<String, Object?>) {
        for (final entry in rawErrors.entries) {
          final value = entry.value;
          if (value is List) {
            errors[entry.key] = value.map((item) => item.toString()).toList();
          }
        }
      }
      return ApiException(
        code: data['code']?.toString() ?? 'API_ERROR',
        message:
            data['title']?.toString() ?? 'The request could not be completed.',
        statusCode: response?.statusCode,
        traceId: data['traceId']?.toString(),
        fieldErrors: errors,
      );
    }
    return ApiException(
      code: _networkCode(exception.type),
      message: _networkMessage(exception.type),
      statusCode: response?.statusCode,
    );
  }

  final String code;
  final String message;
  final int? statusCode;
  final String? traceId;
  final Map<String, List<String>> fieldErrors;

  static String _networkCode(DioExceptionType type) => switch (type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout => 'NETWORK_TIMEOUT',
    DioExceptionType.connectionError => 'NETWORK_UNAVAILABLE',
    DioExceptionType.cancel => 'REQUEST_CANCELLED',
    _ => 'NETWORK_ERROR',
  };

  static String _networkMessage(DioExceptionType type) => switch (type) {
    DioExceptionType.connectionTimeout ||
    DioExceptionType.sendTimeout ||
    DioExceptionType.receiveTimeout =>
      'The request timed out. Check your connection and try again.',
    DioExceptionType.connectionError =>
      'Red Hawks could not reach the service. Check your connection.',
    DioExceptionType.cancel => 'The request was cancelled.',
    _ => 'Something went wrong while contacting Red Hawks.',
  };

  @override
  String toString() => 'ApiException($code, $statusCode, $traceId)';
}
