/// Uygulamadaki tüm rota adları.
abstract final class AppRoutes {
  static const String language = '/language';
  static const String onboarding = '/onboarding';
  static const String genreSelection = '/genres';
  static const String shell = '/';
  static const String movieDetail = '/movie';
  static const String actor = '/actor';
}

/// Tür seçim ekranının nereden açıldığı.
enum GenreSelectionMode {
  /// İlk kurulum akışı: bitince ana sayfaya gider.
  onboarding,

  /// Ayarlardan düzenleme: bitince geri döner.
  edit,
}

/// Onboarding ekranının nereden açıldığı.
enum OnboardingMode {
  /// İlk kurulum: bitince tür seçimine geçer.
  firstRun,

  /// Ayarlardan tekrar izleme: bitince geri döner.
  replay,
}
