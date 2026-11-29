import 'package:dio/dio.dart';
import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/constants/app_languages.dart';
import 'package:filmexplore/core/network/api_exception.dart';
import 'package:flutter/foundation.dart';

/// Tüm TMDB istekleri için tek HTTP istemcisi.
///
/// `api_key`, `language` ve `region` her isteğe otomatik eklenir. Dil,
/// kullanıcı ayarlarından [language] ile güncellenir.
class TmdbClient {
  TmdbClient({Dio? dio})
      : _dio = dio ??
            Dio(
              BaseOptions(
                baseUrl: ApiConstants.baseUrl,
                connectTimeout: ApiConstants.timeout,
                receiveTimeout: ApiConstants.timeout,
                responseType: ResponseType.json,
              ),
            ) {
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.queryParameters = {
            'api_key': ApiConstants.apiKey,
            'language': language.tmdbLanguage,
            ...options.queryParameters,
          };
          handler.next(options);
        },
      ),
    );
  }

  final Dio _dio;

  /// İsteklerde kullanılacak aktif dil.
  AppLanguage language = AppLanguages.fallback;

  Future<Map<String, dynamic>> get(
    String path, {
    Map<String, dynamic>? query,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(path, queryParameters: query);
      return response.data ?? const {};
    } on DioException catch (e) {
      debugPrint('TMDB $path failed: ${e.type} ${e.message ?? e.error}');
      throw ApiException.fromDio(e);
    }
  }
}
