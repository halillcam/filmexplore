import 'package:filmexplore/colors.dart';
import 'package:filmexplore/views/mainpage_view.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/controllers/theme_controller.dart';
import 'package:filmexplore/controllers/ad_controller.dart';
import 'package:filmexplore/controllers/onboarding_controller.dart';
import 'package:filmexplore/services/local_notification_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'views/language_selection_screen.dart';
import 'views/category_selection_screen.dart';
import 'views/splash_screen.dart';
import 'views/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Bildirim servisini başlat
  await LocalNotificationService.initialize();

  // Controllers'ı initialize et
  Get.put(LocalizationController());
  Get.put(ThemeController());
  Get.put(AdController()); // Reklam controller'ını başlat
  Get.put(OnboardingController()); // Onboarding controller'ını başlat

  final prefs = await SharedPreferences.getInstance();
  final languageSelected = prefs.getBool('language_selected') ?? false;
  final categoriesSelected = prefs.getBool('categories_selected') ?? false;
  final hasSeenOnboarding = prefs.getBool('has_seen_onboarding') ?? false;
  runApp(
    Phoenix(
      child: MyApp(
        languageSelected: languageSelected,
        categoriesSelected: categoriesSelected,
        hasSeenOnboarding: hasSeenOnboarding,
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool languageSelected;
  final bool categoriesSelected;
  final bool hasSeenOnboarding;
  const MyApp({
    super.key,
    required this.languageSelected,
    required this.categoriesSelected,
    required this.hasSeenOnboarding,
  });

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();

    return Obx(() {
      // Tema değiştiğinde rebuild et
      final isDark = themeController.isDarkMode.value;
      final baseTextTheme = GoogleFonts.plusJakartaSansTextTheme(
          isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme);

      return GetMaterialApp(
        title: 'Filmexplore',
        debugShowCheckedModeBanner: false,
        theme: (isDark ? ThemeData.dark() : ThemeData.light()).copyWith(
          scaffoldBackgroundColor: ProjectColors.scaffoldBgColor,
          colorScheme: isDark
              ? ColorScheme.dark(
                  background: ProjectColors.scaffoldBgColor,
                  surface: ProjectColors.surface,
                  primary: ProjectColors.primary,
                  secondary: ProjectColors.secondary,
                  onPrimary: Colors.white,
                  onSecondary: Colors.white,
                  onSurface: ProjectColors.textPrimary,
                )
              : ColorScheme.light(
                  background: ProjectColors.scaffoldBgColor,
                  surface: ProjectColors.surface,
                  primary: ProjectColors.primary,
                  secondary: ProjectColors.secondary,
                  onPrimary: Colors.white,
                  onSecondary: Colors.white,
                  onSurface: ProjectColors.textPrimary,
                ),
          appBarTheme: AppBarTheme(
            centerTitle: true,
            backgroundColor: ProjectColors.surfaceHigh,
            elevation: 0,
            foregroundColor: ProjectColors.textPrimary,
            scrolledUnderElevation: 0,
          ),
          cardTheme: CardThemeData(
            color: ProjectColors.surfaceHigh,
            elevation: 4,
            shadowColor: Colors.black.withOpacity(0.35),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: ProjectColors.border),
            ),
          ),
          textTheme: baseTextTheme.apply(
            bodyColor: ProjectColors.textPrimary,
            displayColor: ProjectColors.textPrimary,
          ),
          snackBarTheme: SnackBarThemeData(
            backgroundColor: ProjectColors.surfaceHigh,
            contentTextStyle: TextStyle(color: ProjectColors.textPrimary),
            behavior: SnackBarBehavior.floating,
          ),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: ProjectColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          inputDecorationTheme: InputDecorationTheme(
            filled: true,
            fillColor: ProjectColors.surfaceHigh,
            hintStyle: TextStyle(color: ProjectColors.textSecondary),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: ProjectColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: ProjectColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: ProjectColors.primary),
            ),
          ),
        ),
        initialRoute: '/splash',
        getPages: [
          GetPage(
            name: '/splash',
            page: () => SplashScreen(
              languageSelected: languageSelected,
              categoriesSelected: categoriesSelected,
              hasSeenOnboarding: hasSeenOnboarding,
            ),
          ),
          GetPage(name: '/onboarding', page: () => const OnboardingScreen()),
          GetPage(name: '/language', page: () => const LanguageSelectionScreen()),
          GetPage(name: '/category', page: () => CategorySelectionScreen()),
          GetPage(name: '/main', page: () => const MainpageView()),
        ],
      );
    });
  }
}
