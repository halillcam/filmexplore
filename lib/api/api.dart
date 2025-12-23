import 'package:filmexplore/models/movie.dart';
import 'package:filmexplore/widgets/constant.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/services/base_service.dart';
import 'package:get/get.dart';

/// API servisler - TMDB ile iletişim
class Api extends BaseService {
  static const String _apiKey = Constant.apiKey;

  /// Localization controller'ı al
  LocalizationController get _localizationController {
    try {
      return Get.find<LocalizationController>();
    } catch (e) {
      Get.put(LocalizationController());
      return Get.find<LocalizationController>();
    }
  }

  /// Mevcut dil kodunu al
  String get _language => _localizationController.getLanguageCode();

  String get _trendingUrl => '/trending/movie/day?api_key=$_apiKey&language=$_language';
  String get _upComingUrl => '/movie/upcoming?api_key=$_apiKey&language=$_language';

  /// Trend filmleri getir
  Future<List<Movie>> getTrendingMovies() async {
    return await safeApiCall<List<Movie>>(
          () async {
            final response = await dio.get(_trendingUrl);
            return _parseMovieList(response.data);
          },
          defaultValue: [],
          onError: (error) => print('Error fetching trending movies: $error'),
        ) ??
        [];
  }

  /// Yakında çıkacak filmleri getir
  Future<List<Movie>> getUpcomingMovies() async {
    return await safeApiCall<List<Movie>>(
          () async {
            final response = await dio.get(_upComingUrl);
            return _parseMovieList(response.data);
          },
          defaultValue: [],
          onError: (error) => print('Error fetching upcoming movies: $error'),
        ) ??
        [];
  }

  /// Film ara
  Future<List<Movie>> searchMovies(String query) async {
    final url = '/search/movie?api_key=$_apiKey&query=$query&language=$_language';
    return await safeApiCall<List<Movie>>(
          () async {
            final response = await dio.get(url);
            return _parseMovieList(response.data);
          },
          defaultValue: [],
          onError: (error) => print('Error searching movies: $error'),
        ) ??
        [];
  }

  /// Kategori ID'sine göre filmler al
  Future<List<Movie>> getMoviesByGenre(int genreId) async {
    // En az 100 oy almış ve 6.0+ puana sahip filmleri getir
    final url =
        '/discover/movie?api_key=$_apiKey&language=$_language&with_genres=$genreId&sort_by=vote_average.desc&vote_count.gte=100&vote_average.gte=6.0&page=1';
    return await safeApiCall<List<Movie>>(
          () async {
            final response = await dio.get(url);
            return _parseMovieList(response.data);
          },
          defaultValue: [],
          onError: (error) => print('Error fetching movies by genre: $error'),
        ) ??
        [];
  }

  /// Film detaylarını getir (trailer, oyuncular ve watch providers dahil)
  Future<Movie?> getMovieDetails(int movieId) async {
    // append_to_response ile videos, credits ve watch/providers bilgilerini de alıyoruz
    final url =
        '/movie/$movieId?api_key=$_apiKey&language=$_language&append_to_response=videos,credits,watch/providers';
    return await safeApiCall<Movie?>(
      () async {
        final response = await dio.get(url);
        if (response.data != null) {
          return Movie.fromJson(response.data);
        }
        return null;
      },
      defaultValue: null,
      onError: (error) => print('Error fetching movie details: $error'),
    );
  }

  /// Oyuncu detaylarını getir
  Future<Map<String, dynamic>?> getActorDetails(int actorId) async {
    final url = '/person/$actorId?api_key=$_apiKey&language=$_language';
    return await safeApiCall<Map<String, dynamic>?>(
      () async {
        final response = await dio.get(url);
        return response.data as Map<String, dynamic>?;
      },
      defaultValue: null,
      onError: (error) => print('Error fetching actor details: $error'),
    );
  }

  /// Oyuncunun oynadığı filmleri getir
  Future<List<Movie>> getActorMovies(int actorId) async {
    final url = '/person/$actorId/movie_credits?api_key=$_apiKey&language=$_language';
    return await safeApiCall<List<Movie>>(
          () async {
            final response = await dio.get(url);
            final data = response.data as Map<String, dynamic>?;
            final cast = data?['cast'] as List?;

            if (cast != null && cast.isNotEmpty) {
              return cast
                  .map((movie) {
                    try {
                      return Movie.fromJson(movie as Map<String, dynamic>);
                    } catch (e) {
                      print('Error parsing actor movie: $e');
                      return null;
                    }
                  })
                  .whereType<Movie>()
                  .toList();
            }
            return [];
          },
          defaultValue: [],
          onError: (error) => print('Error fetching actor movies: $error'),
        ) ??
        [];
  }

  /// JSON response'u Movie list'e çevir
  List<Movie> _parseMovieList(dynamic responseData) {
    try {
      final data = responseData as Map<String, dynamic>?;
      final results = data?['results'];

      if (results is List && results.isNotEmpty) {
        return results
            .map((movie) {
              try {
                return Movie.fromJson(movie as Map<String, dynamic>);
              } catch (e) {
                print('Error parsing movie: $e');
                return null;
              }
            })
            .whereType<Movie>()
            .toList();
      }
      return [];
    } catch (e) {
      print('Error parsing response: $e');
      return [];
    }
  }
}
