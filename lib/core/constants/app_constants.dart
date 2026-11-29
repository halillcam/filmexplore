/// Uygulama genelindeki sabitler.
abstract final class AppConstants {
  static const String appName = 'Filmexplore';

  static const String privacyPolicyUrl =
      'https://halillcam.github.io/Filmexplore_Privacy_Policy/';
  static const String faqUrl =
      'https://github.com/halillcam/halillcam/blob/main/filmexplore_sss';

  static String youtubeUrl(String key) => 'https://www.youtube.com/watch?v=$key';

  static const Duration searchDebounce = Duration(milliseconds: 450);
  static const int minSearchLength = 2;
  static const int maxCast = 15;
}

/// Boşluk ve köşe yarıçapı ölçüleri.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 24;
  static const double xxl = 32;

  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;
}

/// Liste ve kart ölçüleri.
abstract final class AppSizes {
  static const double posterWidth = 128;
  static const double posterHeight = 192;
  static const double posterListHeight = 250;
  static const double heroCarouselHeight = 420;
  static const double castAvatar = 72;
}
