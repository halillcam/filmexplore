import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/localization/app_localization.dart';
import 'package:filmexplore/colors.dart';
import 'category_selection_screen.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  late LocalizationController localizationController;
  AppLanguage? selectedLanguage;

  @override
  void initState() {
    super.initState();
    // Eğer zaten initialize edilmişse find et, değilse put et
    try {
      localizationController = Get.find<LocalizationController>();
    } catch (e) {
      localizationController = Get.put(LocalizationController());
    }
    selectedLanguage = localizationController.currentLanguage.value;
  }

  Future<void> _saveLanguageAndContinue() async {
    if (selectedLanguage == null) return;

    // SharedPreferences'a dil seçimini kaydet
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('language_selected', true);

    // Kategori seçme ekranına git - Get.offNamed kullanarak route stack'i temizle
    Get.offNamed('/category');
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // İlk ekran olduğu için geri tuşuna basıldığında uygulamadan çık
        return true;
      },
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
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
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Üst kısım - Sabit
                  Column(
                    children: [
                      Icon(
                        Icons.language_rounded,
                        size: 80,
                        color: ProjectColors.primary,
                      ),
                      const SizedBox(height: 24),
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: const [Color(0xFF8B5CF6), Color(0xFF22D3EE)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(bounds),
                        child: Text(
                          'Filmexplore',
                          style: GoogleFonts.poppins(
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Obx(
                        () => Text(
                          localizationController.translate('select_language'),
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: ProjectColors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(
                        () => Text(
                          localizationController.translate('language_subtitle'),
                          style: GoogleFonts.roboto(
                            fontSize: 14,
                            color: ProjectColors.textSecondary,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                  // Orta kısım - Kaydırılabilir dil listesi
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          ...AppLanguage.values.map((language) {
                            final isSelected = selectedLanguage == language;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12.0),
                              child: GestureDetector(
                                onTap: () async {
                                  // Dili değiştir
                                  await localizationController.changeLanguage(language.code);
                                  // Sonra UI güncelle
                                  setState(() {
                                    selectedLanguage = language;
                                  });
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 16,
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: isSelected
                                        ? LinearGradient(
                                            colors: [
                                              ProjectColors.primary,
                                              ProjectColors.secondary,
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          )
                                        : LinearGradient(
                                            colors: [
                                              ProjectColors.surface,
                                              ProjectColors.surfaceHigh,
                                            ],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(
                                      color:
                                          isSelected ? ProjectColors.primary : ProjectColors.border,
                                      width: isSelected ? 2 : 1,
                                    ),
                                    boxShadow: isSelected
                                        ? [
                                            BoxShadow(
                                              color: ProjectColors.primary.withOpacity(0.3),
                                              blurRadius: 16,
                                              offset: const Offset(0, 8),
                                            ),
                                          ]
                                        : [],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          ClipRRect(
                                            borderRadius: BorderRadius.circular(4),
                                            child: Image.asset(
                                              _getFlagAsset(language),
                                              height: 24,
                                              width: 36,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          const SizedBox(width: 12),
                                          Text(
                                            language.name,
                                            style: GoogleFonts.plusJakartaSans(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                              color: isSelected
                                                  ? Colors.white
                                                  : ProjectColors.textPrimary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (isSelected)
                                        const Icon(
                                          Icons.check_circle_rounded,
                                          color: Colors.white,
                                          size: 24,
                                        ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Alt kısım - Devam butonu
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: selectedLanguage != null ? _saveLanguageAndContinue : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ProjectColors.primary,
                        disabledBackgroundColor: ProjectColors.border,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Obx(
                        () => Text(
                          localizationController.translate('continue'),
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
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
