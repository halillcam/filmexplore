import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class Api {
  static const _trendingUrl =
      'https://api.themoviedb.org/3/trending/movie/day?api_key=${Constant.apiKey}&language=${ProjectLanguages.trLanguage}';
  static const _topRatedUrl =
      'https://api.themoviedb.org/3/movie/top_rated?api_key=${Constant.apiKey}&language=${ProjectLanguages.trLanguage}';
  static const _upComingUrl =
      'https://api.themoviedb.org/3/movie/upcoming?api_key=${Constant.apiKey}&language=${ProjectLanguages.trLanguage}';

  Future<List<Movie>?> getTrendingMovies() async {
    final response = await http.get(Uri.parse(_trendingUrl));
    if (response.statusCode == 200) {
      final decodeData = json.decode(response.body)['results'] as List;
      return decodeData.map((movie) => Movie.fromJson(movie)).toList();
    } else {
      throw Exception('Siktir git');
    }
  }

  Future<List<Movie>?> getTopRatedMovies() async {
    final response = await http.get(Uri.parse(_topRatedUrl));
    if (response.statusCode == 200) {
      final decodeData = json.decode(response.body)['results'] as List;
      return decodeData.map((movie) => Movie.fromJson(movie)).toList();
    } else {
      throw Exception('Siktir git');
    }
  }

  Future<List<Movie>?> getUpcomingMovies() async {
    final response = await http.get(Uri.parse(_upComingUrl));
    if (response.statusCode == 200) {
      final decodeData = json.decode(response.body)['results'] as List;
      return decodeData.map((movie) => Movie.fromJson(movie)).toList();
    } else {
      throw Exception('Siktir git');
    }
  }

  Future<List<Movie>?> searchMovies(String query) async {
    final url =
        'https://api.themoviedb.org/3/search/movie?api_key=${Constant.apiKey}&query=$query&language=tr';
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final decodeData = json.decode(response.body)['results'] as List;
      return decodeData.map((movie) => Movie.fromJson(movie)).toList();
    } else {
      throw Exception('Arama başarısız');
    }
  }
}

// LANGUAGES
class ProjectLanguages {
  static const String trLanguage = 'tr';
  static const String engLanguage = 'en';
}
