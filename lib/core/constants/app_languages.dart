import 'package:flutter/widgets.dart';

/// Desteklenen bir uygulama dili.
class AppLanguage {
  const AppLanguage({
    required this.code,
    required this.nativeName,
    required this.flag,
    required this.region,
  });

  /// ISO 639-1 dil kodu (ör. `tr`).
  final String code;
  final String nativeName;
  final String flag;

  /// TMDB bölge kodu: vizyon tarihleri ve izleme platformları için.
  final String region;

  Locale get locale => Locale(code);

  /// TMDB `language` parametresi (ör. `tr-TR`).
  String get tmdbLanguage => '$code-$region';
}

abstract final class AppLanguages {
  static const AppLanguage fallback = english;

  static const AppLanguage turkish =
      AppLanguage(code: 'tr', nativeName: 'Türkçe', flag: '🇹🇷', region: 'TR');
  static const AppLanguage english =
      AppLanguage(code: 'en', nativeName: 'English', flag: '🇬🇧', region: 'US');

  static const List<AppLanguage> all = [
    turkish,
    english,
    AppLanguage(code: 'es', nativeName: 'Español', flag: '🇪🇸', region: 'ES'),
    AppLanguage(code: 'de', nativeName: 'Deutsch', flag: '🇩🇪', region: 'DE'),
    AppLanguage(code: 'fr', nativeName: 'Français', flag: '🇫🇷', region: 'FR'),
    AppLanguage(code: 'ru', nativeName: 'Русский', flag: '🇷🇺', region: 'RU'),
    AppLanguage(code: 'it', nativeName: 'Italiano', flag: '🇮🇹', region: 'IT'),
  ];

  static List<Locale> get locales => all.map((l) => l.locale).toList();

  static AppLanguage byCode(String? code) =>
      all.firstWhere((l) => l.code == code, orElse: () => fallback);
}
