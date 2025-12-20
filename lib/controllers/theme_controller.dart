import 'package:get/get.dart';
import '../Services/theme_service.dart';

class ThemeController extends GetxController {
  var isDarkMode = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadThemePreference();
  }

  Future<void> loadThemePreference() async {
    isDarkMode.value = await ThemeService.isDarkMode();
  }

  Future<void> toggleTheme() async {
    isDarkMode.value = !isDarkMode.value;
    await ThemeService.setDarkMode(isDarkMode.value);
  }

  Future<void> setTheme(bool dark) async {
    isDarkMode.value = dark;
    await ThemeService.setDarkMode(dark);
  }
}
