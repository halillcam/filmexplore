import 'package:dio/dio.dart';
import 'package:filmexplore/config/app_constants.dart';

/// Tüm API servisler için base class
/// Error handling, timeout, interceptor'lar merkezi yönetim
abstract class BaseService {
  late Dio _dio;

  BaseService() {
    _initializeDio();
  }

  /// Dio'yu initialize et
  void _initializeDio() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: Duration(seconds: AppConstants.apiTimeoutSeconds),
        receiveTimeout: Duration(seconds: AppConstants.apiTimeoutSeconds),
        sendTimeout: Duration(seconds: AppConstants.apiTimeoutSeconds),
      ),
    );

    // Interceptor'ları ekle
    _dio.interceptors.add(LoggingInterceptor());
    _dio.interceptors.add(ErrorHandlingInterceptor());
  }

  /// Dio instance'ını getir
  Dio get dio => _dio;

  /// Safe API call yapıp error handling ile cevap döndür
  Future<T?> safeApiCall<T>(
    Future<T> Function() apiCall, {
    T? defaultValue,
    void Function(String)? onError,
  }) async {
    try {
      return await apiCall();
    } on DioException catch (e) {
      final errorMessage = _formatDioError(e);
      onError?.call(errorMessage);
      return defaultValue;
    } catch (e) {
      final errorMessage = 'An unexpected error occurred: ${e.toString()}';
      onError?.call(errorMessage);
      return defaultValue;
    }
  }

  /// DioException'ı user-friendly mesaja çevir
  String _formatDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return 'Connection timeout. Please check your internet connection.';
      case DioExceptionType.sendTimeout:
        return 'Request timeout. Please try again.';
      case DioExceptionType.receiveTimeout:
        return 'Response timeout. Please try again.';
      case DioExceptionType.badResponse:
        if (e.response?.statusCode == 404) {
          return 'Resource not found.';
        }
        if (e.response?.statusCode == 401) {
          return 'Unauthorized. Please check your credentials.';
        }
        return 'Server error: ${e.response?.statusCode}';
      case DioExceptionType.badCertificate:
        return 'SSL certificate error.';
      case DioExceptionType.connectionError:
        return 'Connection error. Please check your internet.';
      case DioExceptionType.unknown:
        return 'An unknown error occurred.';
      default:
        return 'An error occurred: ${e.message}';
    }
  }
}

/// Logging interceptor - tüm API calls'ları log et
class LoggingInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    print('🚀 API Request: ${options.method} ${options.path}');
    print('📝 Parameters: ${options.queryParameters}');
    return super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    print('✅ API Response: ${response.statusCode} ${response.requestOptions.path}');
    return super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    print('❌ API Error: ${err.type} ${err.message}');
    return super.onError(err, handler);
  }
}

/// Error handling interceptor
class ErrorHandlingInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Burada global error handling yapılabilir
    return super.onError(err, handler);
  }
}
