import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/config/app_constants.dart';
import 'package:filmexplore/localization/app_strings.dart';
import 'package:filmexplore/controllers/localization_controller.dart';
import 'package:filmexplore/views/settings_screen.dart';

/// Custom Drawer widget
class CustomDrawer extends StatelessWidget {
  final VoidCallback? onSettingsPressed;
  final VoidCallback? onAboutPressed;

  const CustomDrawer({
    Key? key,
    this.onSettingsPressed,
    this.onAboutPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localization = Get.find<LocalizationController>();

    return Drawer(
      backgroundColor: ProjectColors.scaffoldBgColor,
      child: Column(
        children: [
          _buildDrawerHeader(),
          Expanded(
            child: _buildDrawerMenu(context, localization),
          ),
          _buildDrawerFooter(context, localization),
        ],
      ),
    );
  }

  Widget _buildDrawerHeader() {
    return DrawerHeader(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [ProjectColors.primary, ProjectColors.secondary],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.movie_filter_rounded,
              color: Colors.white, size: AppConstants.iconSizeXL),
          const SizedBox(height: AppConstants.appPadding),
          Obx(
            () => Text(
              Get.find<LocalizationController>().translate(AppStrings.filmexplore),
              style: GoogleFonts.plusJakartaSans(
                fontSize: AppConstants.fontSizeHeroTitle,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerMenu(BuildContext context, LocalizationController localization) {
    return ListView(
      children: [
        ListTile(
          leading: const Icon(Icons.settings_rounded, color: ProjectColors.textPrimary),
          title: Obx(
            () => Text(
              localization.translate(AppStrings.settings),
              style: const TextStyle(
                color: ProjectColors.textPrimary,
                fontSize: AppConstants.fontSizeLarge,
              ),
            ),
          ),
          onTap: () {
            Navigator.pop(context);
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen()),
            );
          },
        ),
        Divider(color: ProjectColors.border),
      ],
    );
  }

  Widget _buildDrawerFooter(BuildContext context, LocalizationController localization) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.appPadding),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: () => _launchURL(localization),
          icon: const Icon(Icons.info_rounded, color: Colors.white),
          label: Obx(
            () => Text(
              localization.translate(AppStrings.about),
              style: GoogleFonts.plusJakartaSans(
                fontSize: AppConstants.fontSizeMedium,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: ProjectColors.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: AppConstants.appPadding),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _launchURL(LocalizationController localization) async {
    final Uri url = Uri.parse(AppConstants.githubUrl);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        _showErrorSnackbar(localization.translate(AppStrings.urlError));
      }
    } catch (e) {
      _showErrorSnackbar('${localization.translate(AppStrings.error)}$e');
    }
  }

  void _showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      backgroundColor: ProjectColors.danger,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }
}
