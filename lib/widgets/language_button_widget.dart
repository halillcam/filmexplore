import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/config/app_constants.dart';
import 'package:filmexplore/localization/app_localization.dart';

/// Dil seçim ekranındaki dil button'ı
class LanguageButtonWidget extends StatelessWidget {
  final AppLanguage language;
  final bool isSelected;
  final VoidCallback onTap;

  const LanguageButtonWidget({
    Key? key,
    required this.language,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.animationDurationMedium,
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.appPadding,
          vertical: AppConstants.appPadding,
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
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusLarge),
          border: Border.all(
            color: isSelected ? ProjectColors.primary : ProjectColors.border,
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
            Text(
              language.name,
              style: GoogleFonts.plusJakartaSans(
                fontSize: AppConstants.fontSizeLarge,
                fontWeight: FontWeight.w600,
                color: isSelected ? Colors.white : ProjectColors.textPrimary,
              ),
            ),
            if (isSelected)
              const Icon(
                Icons.check_circle_rounded,
                color: Colors.white,
                size: AppConstants.iconSizeMedium,
              ),
          ],
        ),
      ),
    );
  }
}
