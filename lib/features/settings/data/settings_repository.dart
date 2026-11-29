import 'package:filmexplore/core/constants/storage_keys.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Kullanıcı tercihlerini cihazda saklar.
class SettingsRepository {
  SettingsRepository(this._prefs);

  final SharedPreferences _prefs;

  String? get languageCode => _prefs.getString(StorageKeys.languageCode);
  Future<void> setLanguageCode(String code) async {
    await _prefs.setString(StorageKeys.languageCode, code);
    await _prefs.setBool(StorageKeys.languageSelected, true);
  }

  bool get languageSelected => _prefs.getBool(StorageKeys.languageSelected) ?? false;

  ThemeMode get themeMode {
    final saved = _prefs.getString(StorageKeys.themeMode);
    if (saved != null) {
      return ThemeMode.values.firstWhere((m) => m.name == saved, orElse: () => ThemeMode.dark);
    }
    // Eski sürüm sadece koyu/açık tutuyordu.
    final legacyDark = _prefs.getBool(StorageKeys.legacyIsDarkMode);
    if (legacyDark != null) return legacyDark ? ThemeMode.dark : ThemeMode.light;
    return ThemeMode.dark;
  }

  Future<void> setThemeMode(ThemeMode mode) => _prefs.setString(StorageKeys.themeMode, mode.name);

  bool get notificationsEnabled => _prefs.getBool(StorageKeys.notificationsEnabled) ?? true;
  Future<void> setNotificationsEnabled(bool value) =>
      _prefs.setBool(StorageKeys.notificationsEnabled, value);

  bool get hasSeenOnboarding => _prefs.getBool(StorageKeys.hasSeenOnboarding) ?? false;
  Future<void> setHasSeenOnboarding() => _prefs.setBool(StorageKeys.hasSeenOnboarding, true);

  bool get genresSelected => _prefs.getBool(StorageKeys.genresSelected) ?? false;

  List<int> get selectedGenreIds =>
      (_prefs.getStringList(StorageKeys.selectedGenres) ?? const [])
          .map(int.tryParse)
          .whereType<int>()
          .toList();

  Future<void> setSelectedGenreIds(List<int> ids) async {
    await _prefs.setStringList(StorageKeys.selectedGenres, ids.map((e) => '$e').toList());
    await _prefs.setBool(StorageKeys.genresSelected, true);
  }
}
