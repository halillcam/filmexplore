import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:dio/dio.dart';
import 'dart:convert';

class Api {
  static const _baseUrl = 'https://api.themoviedb.org/3';
  static const _apiKey = Constant.apiKey;
  static const _language = ProjectLanguages.trLanguage;

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      contentType: 'application/json',
    ),
  );

  String get _trendingUrl => '/trending/movie/day?api_key=$_apiKey&language=$_language';
  String get _upComingUrl => '/movie/upcoming?api_key=$_apiKey&language=$_language';

  Future<List<Movie>> getTrendingMovies() async {
    try {
      final response = await _dio.get(_trendingUrl);
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data as Map<String, dynamic>?;
        final results = data?['results'];
        if (results is List && results.isNotEmpty) {
          return results
              .map((movie) {
                try {
                  return Movie.fromJson(movie as Map<String, dynamic>);
                } catch (e) {
                  print('Film parse hatası: $e, movie: $movie');
                  return null;
                }
              })
              .whereType<Movie>()
              .toList();
        }
      }
      print('getTrendingMovies: Beklenen format bulunamadı');
      return [];
    } on DioException catch (e) {
      print('getTrendingMovies Dio hatası: ${e.message}, statusCode: ${e.response?.statusCode}');
      return [];
    } catch (e) {
      print('getTrendingMovies genel hatası: $e');
      return [];
    }
  }

  Future<List<Movie>> getUpcomingMovies() async {
    try {
      final response = await _dio.get(_upComingUrl);
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data as Map<String, dynamic>?;
        final results = data?['results'];
        if (results is List && results.isNotEmpty) {
          return results
              .map((movie) {
                try {
                  return Movie.fromJson(movie as Map<String, dynamic>);
                } catch (e) {
                  print('Film parse hatası: $e, movie: $movie');
                  return null;
                }
              })
              .whereType<Movie>()
              .toList();
        }
      }
      print('getUpcomingMovies: Beklenen format bulunamadı');
      return [];
    } on DioException catch (e) {
      print('getUpcomingMovies Dio hatası: ${e.message}, statusCode: ${e.response?.statusCode}');
      return [];
    } catch (e) {
      print('getUpcomingMovies genel hatası: $e');
      return [];
    }
  }

  Future<List<Movie>> searchMovies(String query) async {
    try {
      final url = '/search/movie?api_key=$_apiKey&query=$query&language=$_language';
      final response = await _dio.get(url);
      if (response.statusCode == 200 && response.data != null) {
        final data = response.data as Map<String, dynamic>?;
        final results = data?['results'];
        if (results is List && results.isNotEmpty) {
          return results
              .map((movie) {
                try {
                  return Movie.fromJson(movie as Map<String, dynamic>);
                } catch (e) {
                  print('Film parse hatası: $e, movie: $movie');
                  return null;
                }
              })
              .whereType<Movie>()
              .toList();
        }
      }
      print('searchMovies: Beklenen format bulunamadı');
      return [];
    } on DioException catch (e) {
      print('searchMovies Dio hatası: ${e.message}, statusCode: ${e.response?.statusCode}');
      return [];
    } catch (e) {
      print('searchMovies genel hatası: $e');
      return [];
    }
  }
}

// LANGUAGES
class ProjectLanguages {
  static const String trLanguage = 'tr';
  static const String engLanguage = 'en';
}
