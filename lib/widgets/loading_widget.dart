import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/config/app_constants.dart';
import 'package:filmexplore/localization/app_strings.dart';
import 'package:get/get.dart';
import 'package:filmexplore/controllers/localization_controller.dart';

/// Standart loading göstergesi
class LoadingWidget extends StatelessWidget {
  final String? customMessage;
  final double iconSize;

  const LoadingWidget({
    Key? key,
    this.customMessage,
    this.iconSize = AppConstants.iconSizeXL,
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
            SizedBox(
              width: iconSize,
              height: iconSize,
              child: const CircularProgressIndicator(
                color: ProjectColors.primary,
                strokeWidth: 3,
              ),
            ),
            const SizedBox(height: AppConstants.appPadding),
            Obx(
              () => Text(
                customMessage ?? localization.translate(AppStrings.loading),
                style: GoogleFonts.roboto(
                  color: ProjectColors.textSecondary,
                  fontSize: AppConstants.fontSizeLarge,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
