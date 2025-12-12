import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:filmexplore/controllers/category_controller.dart';
import 'package:filmexplore/Services/category_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../colors.dart';

class CategorySelectionScreen extends StatelessWidget {
  final CategoryController controller = Get.put(CategoryController());

  CategorySelectionScreen({super.key}) {
    CategoryService.fetchCategories(controller);
  }

  Future<void> _saveSelectedCategories(List<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('selected_categories', ids.map((e) => e.toString()).toList());
    await prefs.setBool('categories_selected', true);
  }

  void _onContinue(BuildContext context) async {
    final selected = controller.selectedCategoryIds;
    if (selected.isEmpty) {
      Get.snackbar('Uyarı', 'Lütfen en az bir kategori seçin.',
          backgroundColor: ProjectColors.warning, colorText: Colors.white);
      return;
    }
    await _saveSelectedCategories(selected);
    Get.offAllNamed('/main');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ProjectColors.scaffoldBgColor,
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  SizedBox(
                    width: 50,
                    height: 50,
                    child: CircularProgressIndicator(
                      color: ProjectColors.primary,
                      strokeWidth: 3,
                    ),
                  ),
                  SizedBox(height: 24),
                  Text(
                    'Kategoriler yükleniyor...',
                    style: TextStyle(
                      color: ProjectColors.textSecondary,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'Film',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: ProjectColors.primary,
                        ),
                      ),
                      TextSpan(
                        text: 'explore',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: ProjectColors.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Hoşgeldiniz! Zevkinize göre kategorileri seçin.',
                  style: TextStyle(
                    fontSize: 16,
                    color: ProjectColors.textSecondary,
                    height: 1.5,
                  ),
                ),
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
                              child: Text(
                                cat.name,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: cat.selected ? Colors.white : ProjectColors.textPrimary,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 14,
                                  height: 1.3,
                                ),
                              ),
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
                    child: const Text(
                      'Devam Et',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
