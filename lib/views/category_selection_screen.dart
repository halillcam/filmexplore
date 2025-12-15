import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:filmexplore/controllers/category_controller.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/Services/category_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../colors.dart';
import 'package:google_fonts/google_fonts.dart';

class CategorySelectionScreen extends StatefulWidget {
  const CategorySelectionScreen({super.key});

  @override
  State<CategorySelectionScreen> createState() => _CategorySelectionScreenState();
}

class _CategorySelectionScreenState extends State<CategorySelectionScreen> {
  late CategoryController controller;
  late LocalizationController localizationController;

  // Kategori ID'lerini localization key'lerine map et
  final Map<int, String> genreKeyMap = {
    28: 'action',
    35: 'comedy',
    80: 'crime',
    99: 'documentary',
    18: 'drama',
    10751: 'family',
    14: 'fantasy',
    36: 'history',
    27: 'horror',
    10402: 'music',
    9648: 'mystery',
    10749: 'romance',
    878: 'science_fiction',
    53: 'thriller',
    10752: 'war',
    37: 'western',
  };

  @override
  void initState() {
    super.initState();
    controller = Get.put(CategoryController());
    localizationController = Get.find<LocalizationController>();
    CategoryService.fetchCategories(controller);

    // Dil değiştiğinde UI'ı güncelle
    ever(localizationController.currentLanguageCode, (_) {
      setState(() {});
    });
  }

  Future<void> _saveSelectedCategories(List<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('selected_categories', ids.map((e) => e.toString()).toList());
    await prefs.setBool('categories_selected', true);
  }

  void _onContinue(BuildContext context) async {
    final selected = controller.selectedCategoryIds;
    if (selected.isEmpty) {
      Get.snackbar(
        localizationController.translate('warning'),
        localizationController.translate('select_categories'),
        backgroundColor: ProjectColors.warning,
        colorText: Colors.white,
      );
      return;
    }

    // Kategorileri kaydet
    await _saveSelectedCategories(selected);
    print('Seçilen kategoriler kaydedildi: $selected');

    // Bir kaç ms bekle ve sonra navigate et
    await Future.delayed(const Duration(milliseconds: 300));
    Get.offAllNamed('/main');
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // Geri tuşuna basıldığında dil seçimine dön
        Get.offNamed('/language');
        return false; // Navigator.pop'u engelle
      },
      child: Scaffold(
        backgroundColor: ProjectColors.scaffoldBgColor,
        appBar: AppBar(
          backgroundColor: ProjectColors.surface,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_rounded, color: ProjectColors.textPrimary),
            onPressed: () => Get.offNamed('/language'),
          ),
          title: Obx(() => Text(
                localizationController.translate('select_categories'),
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: ProjectColors.textPrimary,
                ),
              )),
          centerTitle: false,
        ),
        body: SafeArea(
          child: Obx(() {
            if (controller.isLoading.value) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(
                      width: 50,
                      height: 50,
                      child: CircularProgressIndicator(
                        color: ProjectColors.primary,
                        strokeWidth: 3,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Obx(() => Text(
                          localizationController.translate('loading_categories'),
                          style: const TextStyle(
                            color: ProjectColors.textSecondary,
                            fontSize: 16,
                          ),
                        )),
                  ],
                ),
              );
            }
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(() => Text(
                        localizationController.translate('category_subtitle'),
                        style: GoogleFonts.roboto(
                          fontSize: 16,
                          color: ProjectColors.textSecondary,
                          height: 1.5,
                        ),
                      )),
                  const SizedBox(height: 32),
                  Expanded(
                    child: GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 2.5,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                      ),
                      itemCount: controller.categories.length,
                      itemBuilder: (context, index) {
                        final cat = controller.categories[index];
                        return GestureDetector(
                          onTap: () => controller.toggleCategory(cat.id),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            decoration: BoxDecoration(
                              gradient: cat.selected
                                  ? LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        ProjectColors.primary,
                                        ProjectColors.primary.withOpacity(0.7),
                                      ],
                                    )
                                  : null,
                              color: cat.selected ? null : ProjectColors.surfaceHigh,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: cat.selected ? ProjectColors.primary : ProjectColors.border,
                                width: cat.selected ? 2 : 1.5,
                              ),
                              boxShadow: [
                                if (cat.selected)
                                  BoxShadow(
                                    color: ProjectColors.primary.withOpacity(0.5),
                                    blurRadius: 12,
                                    spreadRadius: 0,
                                    offset: const Offset(0, 4),
                                  ),
                              ],
                            ),
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Obx(() => Text(
                                      // Kategori ID'sine göre localized ismi al
                                      localizationController
                                          .translate(genreKeyMap[cat.id] ?? cat.name),
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        color:
                                            cat.selected ? Colors.white : ProjectColors.textPrimary,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 14,
                                        height: 1.3,
                                      ),
                                    )),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => _onContinue(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ProjectColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Obx(() => Text(
                            localizationController.translate('continue'),
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          )),
                    ),
                  ),
                ],
              ),
            );
          }),
        ),
      ),
    );
  }
}
