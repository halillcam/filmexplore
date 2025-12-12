import 'package:dio/dio.dart';
import 'package:filmexplore/models/movie.dart';

class PersonalizedMovieService {
  static const String apiKey = '***REMOVED***';
  static const String baseUrl = 'https://api.themoviedb.org/3';

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      contentType: 'application/json',
    ),
  );

  static Future<List<Movie>> fetchTopRatedByCategories(List<int> categoryIds) async {
    try {
      if (categoryIds.isEmpty) return [];

      final genreString = categoryIds.join(',');
      final url =
          '/discover/movie?api_key=$apiKey&language=tr&sort_by=vote_average.desc&vote_count.gte=100&with_genres=$genreString';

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
                  print('Personalized film parse hatası: $e, movie: $movie');
                  return null;
                }
              })
              .whereType<Movie>()
              .toList();
        }
      }

      print('fetchTopRatedByCategories: Beklenen format bulunamadı');
      return [];
    } on DioException catch (e) {
      print(
          'fetchTopRatedByCategories Dio hatası: ${e.message}, statusCode: ${e.response?.statusCode}');
      return [];
    } catch (e) {
      print('fetchTopRatedByCategories genel hatası: $e');
      return [];
    }
  }
}
