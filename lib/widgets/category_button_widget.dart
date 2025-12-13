import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/config/app_constants.dart';
import 'package:filmexplore/controllers/localization_controller.dart';

/// Kategori seçim ekranındaki kategori button'ı
class CategoryButtonWidget extends StatelessWidget {
  final String categoryKey;
  final bool isSelected;
  final VoidCallback onTap;

  const CategoryButtonWidget({
    Key? key,
    required this.categoryKey,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localization = Get.find<LocalizationController>();

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.animationDurationMedium,
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    ProjectColors.primary,
                    ProjectColors.primary.withOpacity(0.7),
                  ],
                )
              : null,
          color: isSelected ? null : ProjectColors.surfaceHigh,
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
          border: Border.all(
            color: isSelected ? ProjectColors.primary : ProjectColors.border,
            width: isSelected ? 2 : 1.5,
          ),
          boxShadow: [
            if (isSelected)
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
            padding: const EdgeInsets.all(AppConstants.appPadding),
            child: Obx(
              () => Text(
                localization.translate(categoryKey),
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  color: isSelected ? Colors.white : ProjectColors.textPrimary,
                  fontWeight: FontWeight.w600,
                  fontSize: AppConstants.fontSizeMedium,
                  height: 1.3,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
