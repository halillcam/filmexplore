import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/config/app_constants.dart';
import 'package:filmexplore/localization/app_strings.dart';
import 'package:get/get.dart';
import 'package:filmexplore/controllers/localization_controller.dart';

/// Boş state için standart widget
class EmptyStateWidget extends StatelessWidget {
  final IconData icon;
  final String titleKey;
  final String? subtitleKey;
  final VoidCallback? onRetry;
  final bool showRetryButton;

  const EmptyStateWidget({
    Key? key,
    required this.icon,
    required this.titleKey,
    this.subtitleKey,
    this.onRetry,
    this.showRetryButton = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localization = Get.find<LocalizationController>();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            ProjectColors.scaffoldBgColor,
            ProjectColors.surface,
          ],
        ),
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: AppConstants.iconSizeXXL,
              color: ProjectColors.textSecondary,
            ),
            const SizedBox(height: AppConstants.appPadding),
            Obx(
              () => Text(
                localization.translate(titleKey),
                style: GoogleFonts.roboto(
                  color: ProjectColors.textSecondary,
                  fontSize: AppConstants.fontSizeLarge,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            if (subtitleKey != null) ...[
              const SizedBox(height: AppConstants.smallPadding),
              Obx(
                () => Text(
                  localization.translate(subtitleKey!),
                  style: GoogleFonts.roboto(
                    color: ProjectColors.textSecondary,
                    fontSize: AppConstants.fontSizeMedium,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
            if (showRetryButton && onRetry != null) ...[
              const SizedBox(height: AppConstants.largePadding),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Obx(
                  () => Text(localization.translate(AppStrings.refresh)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
