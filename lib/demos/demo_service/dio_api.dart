import 'dart:io';

import 'package:dio/dio.dart';
import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:flutter/foundation.dart';

abstract class IDioApi {
  Future<List<Movie>?> getItems();
}

class DioApiService implements IDioApi {
  final Dio _dio;
  DioApiService() : _dio = Dio(BaseOptions(baseUrl: ApiConnections._trendingUrl));

  @override
  Future<List<Movie>?> getItems() async {
    try {
      final response = await _dio.get(ApiConnections._trendingUrl);
      if (response.statusCode == HttpStatus.ok) {
        final _datas = response.data;
        final results = _datas['results'];
        if (results is List) {
          return results.map((e) => Movie.fromJson(e)).toList();
        }
      }
    } on DioException catch (exception) {
      _ShowDebug.showDioError(exception, this);
    }
    return null;
  }
}

// exception
class _ShowDebug {
  static void showDioError<T>(DioException error, T type) {
    if (kDebugMode) {
      print(error.message);
      print(type);
      print("---------");
    }
  }
}

class ApiConnections {
  static const _trendingUrl =
      'https://api.themoviedb.org/3/trending/movie/day?api_key=${Constant.apiKey}';
}
