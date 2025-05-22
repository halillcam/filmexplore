import 'dart:io';

import 'package:filmexplore/Services/moviedb.dart';
import 'package:dio/dio.dart';
import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:flutter/foundation.dart';

abstract class IMovieService {
  Future<List<Movie>?> getItemToService();
}

class MovieService implements IMovieService {
  static const _trendingUrl =
      'https://api.themoviedb.org/3/trending/movie/day?api_key=${Constant.apiKey}';
  //static const _topRatedUrl = 'https://api.themoviedb.org/3/movie/top_rated?api_key=${Constant.apiKey}';
  //static const _upComingUrl = 'https://api.themoviedb.org/3/movie/upcoming?api_key=${Constant.apiKey}';

  final Dio _dio;
  MovieService() : _dio = Dio(BaseOptions(baseUrl: _trendingUrl));
  @override
  Future<List<Movie>?> getItemToService() async {
    try {
      final response = await _dio.get(_trendingUrl);
      if (response.statusCode == HttpStatus.ok) {
        final _datas = response.data;
        if (_datas is List) {
          return _datas.map((e) => Movie.fromJson(e)).toList();
        }
      }
    } on DioException catch (exception) {
      _ShowDebug.showDioError(exception, this);
    }
    return null;
  }
}

class _ShowDebug {
  static void showDioError<T>(DioException error, T type) {
    if (kDebugMode) {
      print(error.message);
      print(type);
      print("---------");
    }
  }
}
