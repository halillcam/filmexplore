import 'package:dio/dio.dart';
import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:get/get.dart';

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
      if (categoryIds.isEmpty) {
        return [];
      }

      // Get dynamic language code
      final localizationController = Get.find<LocalizationController>();
      final languageCode = localizationController.getLanguageCode();

      // Her kategori için ayrı ayrı en iyi 8 filmi al
      final allMovies = <Movie>[];
      final seenIds = <int>{};

      for (final genreId in categoryIds) {
        // En az 100 oy almış ve 6.0+ puana sahip filmleri getir
        final url =
            '/discover/movie?api_key=$apiKey&language=$languageCode&with_genres=$genreId&sort_by=vote_average.desc&vote_count.gte=100&vote_average.gte=6.0&page=1';

        try {
          final response = await _dio.get(url);

          if (response.statusCode == 200 && response.data != null) {
            final data = response.data as Map<String, dynamic>?;
            final results = data?['results'] as List?;

            if (results != null && results.isNotEmpty) {
              // En iyi ilk 8 filmi al
              final topEight = results.take(8).map((movie) {
                try {
                  return Movie.fromJson(movie as Map<String, dynamic>);
                } catch (e) {
                  return null;
                }
              }).whereType<Movie>();

              // Tekrarlanmayan filmler ekle
              for (final movie in topEight) {
                if (movie.id != null && seenIds.add(movie.id!)) {
                  allMovies.add(movie);
                }
              }
            }
          }
        } catch (e) {
          // Dio veya genel hata
        }
      }

      return allMovies;
    } catch (e) {
      return [];
    }
  }
}
