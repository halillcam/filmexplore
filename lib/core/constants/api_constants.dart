/// TMDB API ile ilgili sabitler.
abstract final class ApiConstants {
  static const String baseUrl = 'https://api.themoviedb.org/3';

  /// `env/env.json` dosyasından derleme sırasında okunur:
  /// `flutter run --dart-define-from-file=env/env.json`
  /// Anahtar koda ve git'e yazılmaz.
  static const String apiKey = String.fromEnvironment('TMDB_API_KEY');

  static bool get hasApiKey => apiKey.isNotEmpty;

  static const Duration timeout = Duration(seconds: 20);

  // Endpoint'ler
  static const String trending = '/trending/movie/day';
  static const String upcoming = '/movie/upcoming';
  static const String nowPlaying = '/movie/now_playing';
  static const String topRated = '/movie/top_rated';
  static const String discover = '/discover/movie';
  static const String search = '/search/movie';
  static const String genres = '/genre/movie/list';
  static String movie(int id) => '/movie/$id';
  static String person(int id) => '/person/$id';
  static String personCredits(int id) => '/person/$id/movie_credits';
}

/// TMDB görsel adresleri. Boyutlar ekranda gösterilen boyuta göre seçilir;
/// gereğinden büyük görsel indirmek performansı düşürür.
abstract final class ImageUrls {
  static const String _base = 'https://image.tmdb.org/t/p';

  static String? poster(String? path, {String size = 'w342'}) =>
      path == null || path.isEmpty ? null : '$_base/$size$path';

  static String? backdrop(String? path, {String size = 'w780'}) =>
      path == null || path.isEmpty ? null : '$_base/$size$path';

  static String? profile(String? path, {String size = 'w185'}) =>
      path == null || path.isEmpty ? null : '$_base/$size$path';

  static String? logo(String? path, {String size = 'w92'}) =>
      path == null || path.isEmpty ? null : '$_base/$size$path';
}
