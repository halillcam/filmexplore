/// Tüm uygulama sabitlerini merkezi olarak yönetir
/// Magic numbers'ı burada tutarak kodu daha kolay bakım yapılabilir hale getirir
class AppConstants {
  // ==================== API ====================
  static const String baseUrl = 'https://api.themoviedb.org/3';
  static const String imageBaseUrl = 'https://image.tmdb.org/secure/t/p';
  static const String posterSize = '/w200';
  static const String backdropSize = '/w500';

  // ==================== Timeouts ====================
  static const int apiTimeoutSeconds = 30;
  static const int debounceMilliseconds = 600;
  static const int navigationDelayMilliseconds = 300;

  // ==================== Dimensions ====================
  static const double appPadding = 16.0;
  static const double smallPadding = 8.0;
  static const double largePadding = 24.0;
  static const double extraLargePadding = 32.0;

  static const double borderRadiusSmall = 8.0;
  static const double borderRadiusMedium = 12.0;
  static const double borderRadiusLarge = 16.0;
  static const double borderRadiusXL = 20.0;

  static const double movieCardHeight = 220.0;
  static const double movieCardWidth = 150.0;
  static const double posterHeight = 90.0;
  static const double posterWidth = 60.0;

  static const double trendingCarouselHeight = 320.0;
  static const double trendingCarouselViewportFraction = 0.58;

  // ==================== Font Sizes ====================
  static const double fontSizeSmall = 12.0;
  static const double fontSizeMedium = 14.0;
  static const double fontSizeLarge = 16.0;
  static const double fontSizeXL = 18.0;
  static const double fontSizeXXL = 20.0;
  static const double fontSizeTitle = 26.0;
  static const double fontSizeAppTitle = 28.0;
  static const double fontSizeHeroTitle = 32.0;

  // ==================== Animation Durations ====================
  static const Duration animationDurationFast = Duration(milliseconds: 200);
  static const Duration animationDurationMedium = Duration(milliseconds: 300);
  static const Duration animationDurationSlow = Duration(milliseconds: 500);
  static const Duration carouselAutoPlayDuration = Duration(seconds: 1);

  // ==================== Grid ====================
  static const int categoryGridCrossAxisCount = 2;
  static const double categoryGridAspectRatio = 2.5;
  static const double categoryGridSpacing = 14.0;

  // ==================== Search ====================
  static const int minSearchQueryLength = 2;
  static const int searchResultsLimit = 20;

  // ==================== URLs ====================
  static const String githubUrl =
      'https://github.com/halillcam/halillcam/blob/main/filmexplore_sss';

  // ==================== SharedPreferences Keys ====================
  static const String prefLanguageSelected = 'language_selected';
  static const String prefCategoriesSelected = 'categories_selected';
  static const String prefSelectedCategories = 'selected_categories';
  static const String prefCurrentLanguage = 'current_language';

  // ==================== Movie Genres (TMDB IDs) ====================
  static const Map<int, String> genreMap = {
    28: 'action',
    35: 'comedy',
    80: 'crime',
    99: 'documentary',
    18: 'drama',
    10751: 'family',
    14: 'fantasy',
    36: 'history',
    27: 'horror',
    10402: 'music',
    9648: 'mystery',
    10749: 'romance',
    878: 'science_fiction',
    53: 'thriller',
    10752: 'war',
    37: 'western',
  };

  // ==================== Rating Thresholds ====================
  static const double ratingGood = 7.5;
  static const double ratingMedium = 6.0;

  // ==================== Breakpoints ====================
  static const double screenSmall = 360.0;
  static const double screenMedium = 600.0;
  static const double screenLarge = 840.0;

  // ==================== Icon Sizes ====================
  static const double iconSizeSmall = 16.0;
  static const double iconSizeMedium = 24.0;
  static const double iconSizeLarge = 32.0;
  static const double iconSizeXL = 48.0;
  static const double iconSizeXXL = 64.0;
}

/// Uygulama genelinde kullanılan String'ler (hardcoded değerler)
class AppStringsHardcoded {
  static const String defaultImagePath = '/assets/placeholder.png';
  static const String errorPlaceholder = 'Bilinmeyen Film';
}
