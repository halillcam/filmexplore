/// SharedPreferences anahtarları.
///
/// Eski sürümle aynı anahtar adları korunur; böylece güncelleyen kullanıcıların
/// dil, tema ve tür seçimleri kaybolmaz.
abstract final class StorageKeys {
  static const String languageCode = 'selected_language';
  static const String languageSelected = 'language_selected';
  static const String hasSeenOnboarding = 'has_seen_onboarding';
  static const String genresSelected = 'categories_selected';
  static const String selectedGenres = 'selected_categories';
  static const String notificationsEnabled = 'notifications_enabled';

  /// Eski sürüm: bool (true = koyu). Yeni sürüm [themeMode] kullanır.
  static const String legacyIsDarkMode = 'isDarkMode';
  static const String themeMode = 'theme_mode';

  static const String schedule = 'schedule_items_v2';
  static const String watchlist = 'watchlist_v1';

  /// Eski takvim kayıtları `movie_date_<key>` vb. biçimindeydi.
  static const String legacyScheduleDatePrefix = 'movie_date_';
  static const List<String> legacySchedulePrefixes = [
    'movie_date_',
    'movie_title_',
    'movie_id_',
    'movie_poster_',
    'movie_overview_',
    'movie_release_date_',
    'movie_rating_',
    'movie_watched_',
  ];
}
