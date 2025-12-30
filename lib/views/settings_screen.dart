import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/controllers/theme_controller.dart';
import 'package:filmexplore/controllers/onboarding_controller.dart';
import 'package:filmexplore/localization/app_localization.dart';
import 'package:filmexplore/Services/notification_preference_service.dart';
import 'package:filmexplore/views/onboarding_page.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late LocalizationController localizationController;
  late ThemeController themeController;
  bool _notificationsEnabled = true;

  @override
  void initState() {
    super.initState();
    localizationController = Get.find<LocalizationController>();
    try {
      themeController = Get.find<ThemeController>();
    } catch (e) {
      themeController = Get.put(ThemeController());
    }
    _loadNotificationPreference();
  }

  Future<void> _loadNotificationPreference() async {
    final enabled = await NotificationPreferenceService.areNotificationsEnabled();
    setState(() {
      _notificationsEnabled = enabled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              ProjectColors.scaffoldBgColor,
              ProjectColors.surface,
              ProjectColors.surfaceHigh,
            ],
          ),
        ),
        child: Obx(() => SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildNotificationSection(),
                    const SizedBox(height: 24),
                    _buildThemeSection(),
                    const SizedBox(height: 24),
                    _buildOnboardingSection(),
                    const SizedBox(height: 24),
                    _buildLanguageSection(),
                  ],
                ),
              ),
            )),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      leading: IconButton(
        icon: Icon(Icons.arrow_back_ios, color: ProjectColors.textPrimary),
        onPressed: () => Navigator.pop(context),
      ),
      title: Obx(() => Text(
            localizationController.translate('settings'),
            style: GoogleFonts.plusJakartaSans(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: ProjectColors.textPrimary,
            ),
          )),
      backgroundColor: ProjectColors.surface,
      elevation: 0.5,
    );
  }

  Widget _buildNotificationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizationController.translate('notifications_settings'),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: ProjectColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ProjectColors.surface, ProjectColors.surfaceHigh],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ProjectColors.border, width: 1),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: _notificationsEnabled
                      ? ProjectColors.primary.withOpacity(0.2)
                      : ProjectColors.surfaceHigh,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  _notificationsEnabled ? Icons.notifications_active : Icons.notifications_off,
                  color:
                      _notificationsEnabled ? ProjectColors.primary : ProjectColors.textSecondary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizationController.translate('enable_notifications'),
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ProjectColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _notificationsEnabled
                          ? localizationController.translate('notifications_enabled')
                          : localizationController.translate('notifications_disabled'),
                      style: GoogleFonts.roboto(
                        fontSize: 12,
                        color: ProjectColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _notificationsEnabled,
                onChanged: (value) async {
                  setState(() {
                    _notificationsEnabled = value;
                  });
                  await NotificationPreferenceService.setNotificationsEnabled(value);

                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          value
                              ? localizationController.translate('notifications_enabled')
                              : localizationController.translate('notifications_disabled'),
                          style: GoogleFonts.plusJakartaSans(fontSize: 14),
                        ),
                        backgroundColor:
                            value ? ProjectColors.success : ProjectColors.textSecondary,
                        duration: const Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    );
                  }
                },
                activeColor: ProjectColors.primary,
                activeTrackColor: ProjectColors.primary.withOpacity(0.5),
                inactiveThumbColor: ProjectColors.textSecondary,
                inactiveTrackColor: ProjectColors.surfaceHigh,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildThemeSection() {
    return Obx(() => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizationController.translate('theme_settings'),
              style: GoogleFonts.plusJakartaSans(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: ProjectColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [ProjectColors.surface, ProjectColors.surfaceHigh],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: ProjectColors.border, width: 1),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: themeController.isDarkMode.value
                          ? ProjectColors.primary.withOpacity(0.2)
                          : ProjectColors.warning.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      themeController.isDarkMode.value ? Icons.dark_mode : Icons.light_mode,
                      color: themeController.isDarkMode.value
                          ? ProjectColors.primary
                          : ProjectColors.warning,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          localizationController.translate('theme_mode'),
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: ProjectColors.textPrimary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          themeController.isDarkMode.value
                              ? localizationController.translate('dark_mode')
                              : localizationController.translate('light_mode'),
                          style: GoogleFonts.roboto(
                            fontSize: 12,
                            color: ProjectColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: themeController.isDarkMode.value,
                    onChanged: (value) async {
                      await themeController.setTheme(value);
                      setState(() {}); // Rebuild UI
                    },
                    activeColor: ProjectColors.primary,
                    activeTrackColor: ProjectColors.primary.withOpacity(0.5),
                    inactiveThumbColor: ProjectColors.warning,
                    inactiveTrackColor: ProjectColors.warning.withOpacity(0.5),
                  ),
                ],
              ),
            ),
          ],
        ));
  }

  Widget _buildOnboardingSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizationController.translate('help_and_support'),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: ProjectColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [ProjectColors.surface, ProjectColors.surfaceHigh],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: ProjectColors.border, width: 1),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: ProjectColors.secondary.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.help_outline,
                  color: ProjectColors.secondary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizationController.translate('app_walkthrough'),
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ProjectColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      localizationController.translate('walkthrough_confirm'),
                      style: GoogleFonts.roboto(
                        fontSize: 12,
                        color: ProjectColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: _showOnboardingDialog,
                icon: Icon(
                  Icons.arrow_forward_ios,
                  color: ProjectColors.primary,
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showOnboardingDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return _OnboardingModalContent();
      },
    );
  }

  Widget _buildLanguageSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizationController.translate('language_setting'),
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            color: ProjectColors.textPrimary,
          ),
        ),
        const SizedBox(height: 16),
        Obx(() => Wrap(
              spacing: 12,
              runSpacing: 12,
              children: localizationController.getSupportedLanguages().map((language) {
                final isSelected = localizationController.currentLanguage.value == language;
                return _buildLanguageButton(language, isSelected);
              }).toList(),
            )),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: ProjectColors.surfaceHigh,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: ProjectColors.border, width: 1),
          ),
          child: Row(
            children: [
              Icon(Icons.info_rounded, color: ProjectColors.primary, size: 20),
              const SizedBox(width: 12),
              Expanded(
                child: Obx(() => Text(
                      '${localizationController.translate('language')}: ${localizationController.getSelectedLanguage().name}',
                      style: GoogleFonts.roboto(
                        color: ProjectColors.textSecondary,
                        fontSize: 13,
                      ),
                    )),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLanguageButton(AppLanguage language, bool isSelected) {
    return GestureDetector(
      onTap: () async {
        await localizationController.changeLanguage(language.code);

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '${localizationController.translate('language')}: ${language.name}',
                style: GoogleFonts.plusJakartaSans(fontSize: 14),
              ),
              backgroundColor: ProjectColors.primary,
              duration: const Duration(milliseconds: 800),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
          );

          // Kısa bir gecikme sonrası uygulamayı yeniden başlat
          await Future.delayed(const Duration(milliseconds: 900));
          if (mounted) {
            Phoenix.rebirth(context);
          }
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [ProjectColors.primary, ProjectColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : LinearGradient(
                  colors: [ProjectColors.surface, ProjectColors.surfaceHigh],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? ProjectColors.primary : ProjectColors.border,
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: ProjectColors.primary.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: Image.asset(
                _getFlagAsset(language),
                height: 18,
                width: 27,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              language.name,
              style: GoogleFonts.plusJakartaSans(
                fontWeight: FontWeight.w600,
                fontSize: 13,
                color: isSelected ? Colors.white : ProjectColors.textSecondary,
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              const Icon(Icons.check_rounded, color: Colors.white, size: 16),
            ],
          ],
        ),
      ),
    );
  }

  String _getFlagAsset(AppLanguage language) {
    switch (language) {
      case AppLanguage.turkish:
        return 'assets/turkey_flag.png';
      case AppLanguage.english:
        return 'assets/uk_flag.png';
      case AppLanguage.spanish:
        return 'assets/spain_flag.png';
      case AppLanguage.german:
        return 'assets/germany_flag.png';
      case AppLanguage.french:
        return 'assets/france_flag.png';
      case AppLanguage.russian:
        return 'assets/russian_flag.png';
      case AppLanguage.italian:
        return 'assets/italy_flag.png';
    }
  }
}

class _OnboardingModalContent extends StatefulWidget {
  const _OnboardingModalContent();

  @override
  State<_OnboardingModalContent> createState() => _OnboardingModalContentState();
}

class _OnboardingModalContentState extends State<_OnboardingModalContent> {
  late OnboardingController onboardingController;
  late LocalizationController localizationController;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    onboardingController = Get.find<OnboardingController>();
    localizationController = Get.find<LocalizationController>();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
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
        icon: Icons.theaters,
        iconColor: ProjectColors.secondary,
        title: localizationController.translate('onboarding_watch_title'),
        description: localizationController.translate('onboarding_watch_desc'),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: ProjectColors.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  localizationController.translate('app_walkthrough'),
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: ProjectColors.textPrimary,
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Icon(
                    Icons.close,
                    color: ProjectColors.textSecondary,
                    size: 24,
                  ),
                ),
              ],
            ),
          ),
          // PageView
          Expanded(
            child: PageView(
              controller: _pageController,
              children: _getPages(),
            ),
          ),
          // Navigation Buttons
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    localizationController.translate('walkthrough_no'),
                    style: GoogleFonts.plusJakartaSans(
                      color: ProjectColors.textSecondary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ProjectColors.primary,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  child: Text(
                    localizationController.translate('onboarding_skip'),
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _nextPage() {
    if (_pageController.page! < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pop(context);
    }
  }
}
