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
        print('fetchTopRatedByCategories: Kategori ID\'si yok!');
        return [];
      }

      // Get dynamic language code
      final localizationController = Get.find<LocalizationController>();
      final languageCode = localizationController.getLanguageCode();

      print(
          '✅ fetchTopRatedByCategories - ${categoryIds.length} kategori için en iyi 8 film alınacak');
      print('✅ fetchTopRatedByCategories - Kategori ID\'leri: $categoryIds');
      print('✅ fetchTopRatedByCategories - Dil: $languageCode');

      // Her kategori için ayrı ayrı en iyi 8 filmi al
      final allMovies = <Movie>[];
      final seenIds = <int>{};

      for (final genreId in categoryIds) {
        // En az 100 oy almış ve 6.0+ puana sahip filmleri getir
        final url =
            '/discover/movie?api_key=$apiKey&language=$languageCode&with_genres=$genreId&sort_by=vote_average.desc&vote_count.gte=100&vote_average.gte=6.0&page=1';
        print('✅ Genre $genreId için URL: $url');

        try {
          final response = await _dio.get(url);
          print('✅ Genre $genreId - Status Code: ${response.statusCode}');

          if (response.statusCode == 200 && response.data != null) {
            final data = response.data as Map<String, dynamic>?;
            final results = data?['results'] as List?;

            if (results != null && results.isNotEmpty) {
              // En iyi ilk 8 filmi al
              final topEight = results.take(8).map((movie) {
                try {
                  return Movie.fromJson(movie as Map<String, dynamic>);
                } catch (e) {
                  print('❌ Genre $genreId film parse hatası: $e');
                  return null;
                }
              }).whereType<Movie>();

              // Tekrarlanmayan filmler ekle
              for (final movie in topEight) {
                if (movie.id != null && seenIds.add(movie.id!)) {
                  allMovies.add(movie);
                  print('  ✓ Film eklendi: ${movie.title}');
                } else {
                  print('  ⊘ Tekrarlanan film: ${movie.title}');
                }
              }
            } else {
              print('⚠️ Genre $genreId için sonuç yok');
            }
          } else {
            print('⚠️ Genre $genreId için geçersiz status code: ${response.statusCode}');
          }
        } on DioException catch (e) {
          print('❌ Genre $genreId Dio hatası: ${e.message}');
        } catch (e) {
          print('❌ Genre $genreId genel hatası: $e');
        }
      }

      print(
          '✅ Toplam ${allMovies.length} farklı film toplandı (beklenen: ~${categoryIds.length * 8})');
      return allMovies;
    } on DioException catch (e) {
      print(
          '❌ fetchTopRatedByCategories Dio hatası: ${e.message}, statusCode: ${e.response?.statusCode}');
      print('❌ fetchTopRatedByCategories Response body: ${e.response?.data}');
      return [];
    } catch (e) {
      print('❌ fetchTopRatedByCategories genel hatası: $e');
      return [];
    }
  }
}
