import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/controllers/onboarding_controller.dart';
import 'onboarding_page.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  late OnboardingController onboardingController;
  late LocalizationController localizationController;

  @override
  void initState() {
    super.initState();
    onboardingController = Get.find<OnboardingController>();
    localizationController = Get.find<LocalizationController>();
  }

  List<OnboardingPage> _getPages() {
    return [
      OnboardingPage(
        icon: Icons.explore,
        iconColor: ProjectColors.primary,
        title: localizationController.translate('onboarding_explore_title'),
        description: localizationController.translate('onboarding_explore_desc'),
      ),
      OnboardingPage(
        icon: Icons.calendar_today,
        iconColor: ProjectColors.secondary,
        title: localizationController.translate('onboarding_schedule_title'),
        description: localizationController.translate('onboarding_schedule_desc'),
      ),
      OnboardingPage(
        icon: Icons.person,
        iconColor: ProjectColors.primary,
        title: localizationController.translate('onboarding_actors_title'),
        description: localizationController.translate('onboarding_actors_desc'),
      ),
      OnboardingPage(
        icon: Icons.smart_display,
        iconColor: ProjectColors.warning,
        title: localizationController.translate('onboarding_watch_title'),
        description: localizationController.translate('onboarding_watch_desc'),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => WillPopScope(
        onWillPop: () async => false,
        child: Scaffold(
          backgroundColor: ProjectColors.scaffoldBgColor,
          body: SafeArea(
            child: Column(
              children: [
                // Skip button
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: () => _skipOnboarding(),
                        child: Text(
                          localizationController.translate('onboarding_skip'),
                          style: TextStyle(
                            color: ProjectColors.primary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // PageView
                Expanded(
                  child: PageView(
                    controller: onboardingController.pageController,
                    onPageChanged: (index) {
                      onboardingController.currentPage.value = index;
                    },
                    children: _getPages(),
                  ),
                ),

                // Indicators and Navigation
                Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    children: [
                      // Page Indicators
                      Obx(
                        () => Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            _getPages().length,
                            (index) => Container(
                              height: 8,
                              width: onboardingController.currentPage.value == index ? 24 : 8,
                              margin: const EdgeInsets.symmetric(horizontal: 4),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(4),
                                color: onboardingController.currentPage.value == index
                                    ? ProjectColors.primary
                                    : ProjectColors.textSecondary.withOpacity(0.3),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Navigation Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Previous Button
                          Obx(
                            () => onboardingController.currentPage.value > 0
                                ? OutlinedButton.icon(
                                    onPressed: () => onboardingController.previousPage(),
                                    icon: const Icon(Icons.arrow_back),
                                    label: Text(
                                      localizationController.translate('onboarding_previous'),
                                    ),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: ProjectColors.primary,
                                      side: BorderSide(
                                        color: ProjectColors.primary,
                                      ),
                                    ),
                                  )
                                : const SizedBox.shrink(),
                          ),

                          // Next/Finish Button
                          Obx(
                            () => ElevatedButton.icon(
                              onPressed: () {
                                if (onboardingController.currentPage.value <
                                    _getPages().length - 1) {
                                  onboardingController.nextPage();
                                } else {
                                  _finishOnboarding();
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ProjectColors.primary,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: 12,
                                ),
                              ),
                              icon: Icon(
                                onboardingController.currentPage.value == _getPages().length - 1
                                    ? Icons.done
                                    : Icons.arrow_forward,
                              ),
                              label: Text(
                                onboardingController.currentPage.value == _getPages().length - 1
                                    ? localizationController.translate('onboarding_get_started')
                                    : localizationController.translate('onboarding_next'),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _skipOnboarding() async {
    await _finishOnboarding();
  }

  Future<void> _finishOnboarding() async {
    await onboardingController.completeOnboarding();

    // Kategoriler önceden seçilmişse direkt MainPage'e git
    // (Settings'ten geliyorsak kategoriler zaten seçilmiş)
    final prefs = await SharedPreferences.getInstance();
    final selectedCategories = prefs.getStringList('selectedCategories');

    if (selectedCategories != null && selectedCategories.isNotEmpty) {
      Get.offAllNamed('/main');
    } else {
      Get.offAllNamed('/category');
    }
  }
}
