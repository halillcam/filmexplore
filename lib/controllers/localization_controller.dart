import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:filmexplore/localization/app_localization.dart';

class LocalizationController extends GetxController {
  late SharedPreferences _prefs;
  final RxString currentLanguageCode = 'tr'.obs;
  final Rx<AppLanguage> currentLanguage = AppLanguage.turkish.obs;

  static const String _languageKey = 'selected_language';

  @override
  void onInit() {
    super.onInit();
    _initializeLanguage();
  }

  Future<void> _initializeLanguage() async {
    _prefs = await SharedPreferences.getInstance();
    final savedLanguage = _prefs.getString(_languageKey) ?? 'tr';

    _setLanguage(savedLanguage);
  }

  /// Dili değiştirir ve uygulamayı günceller
  Future<void> changeLanguage(String languageCode) async {
    await _prefs.setString(_languageKey, languageCode);
    _setLanguage(languageCode);
  }

  /// Dili ayarlar ve UI'ı günceller
  void _setLanguage(String languageCode) {
    currentLanguageCode.value = languageCode;

    // AppLanguage enum'ı set et
    switch (languageCode) {
      case 'tr':
        currentLanguage.value = AppLanguage.turkish;
        break;
      case 'en':
        currentLanguage.value = AppLanguage.english;
        break;
      case 'es':
        currentLanguage.value = AppLanguage.spanish;
        break;
      case 'de':
        currentLanguage.value = AppLanguage.german;
        break;
      case 'fr':
        currentLanguage.value = AppLanguage.french;
        break;
      case 'ru':
        currentLanguage.value = AppLanguage.russian;
        break;
      case 'it':
        currentLanguage.value = AppLanguage.italian;
        break;
      default:
        currentLanguage.value = AppLanguage.turkish;
        currentLanguageCode.value = 'tr';
    }
  }

  /// String'i çevir
  String translate(String key) {
    return AppLocalization.translate(key, languageCode: currentLanguageCode.value);
  }

  /// Seçili dili döndür
  AppLanguage getSelectedLanguage() => currentLanguage.value;

  /// Mevcut dil kodunu döndür
  String getLanguageCode() => currentLanguageCode.value;

  /// Tüm desteklenen dilleri döndür
  List<AppLanguage> getSupportedLanguages() => AppLanguage.values;
}
