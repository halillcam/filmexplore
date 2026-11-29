import 'package:dio/dio.dart';

/// Ağ hatalarının UI'a taşınan sade hali.
enum ApiErrorType { noConnection, timeout, server, notFound, unknown }

class ApiException implements Exception {
  const ApiException(this.type, [this.message]);

  factory ApiException.fromDio(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return ApiException(ApiErrorType.timeout, e.message);
      case DioExceptionType.connectionError:
      case DioExceptionType.badCertificate:
        return ApiException(ApiErrorType.noConnection, e.message);
      case DioExceptionType.badResponse:
        final code = e.response?.statusCode;
        return ApiException(
          code == 404 ? ApiErrorType.notFound : ApiErrorType.server,
          'HTTP $code',
        );
      case DioExceptionType.cancel:
      case DioExceptionType.unknown:
        return ApiException(ApiErrorType.noConnection, e.message ?? e.error?.toString());
    }
  }

  final ApiErrorType type;
  final String? message;

  @override
  String toString() => 'ApiException($type, $message)';
}
