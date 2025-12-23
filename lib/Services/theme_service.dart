import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String _themeKey = 'isDarkMode';

  /// Dark mode açık mı?
  static Future<bool> isDarkMode() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool(_themeKey) ?? true; // Varsayılan dark mode
    } catch (e) {
      return true;
    }
  }

  /// Dark mode tercihini kaydet
  static Future<void> setDarkMode(bool isDark) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_themeKey, isDark);
    } catch (e) {
      // Tema tercihi kaydedilirken hata
    }
  }
}
