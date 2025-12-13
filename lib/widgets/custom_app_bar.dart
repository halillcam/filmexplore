import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:filmexplore/colors.dart';
import 'package:filmexplore/config/app_constants.dart';
import 'package:filmexplore/localization/app_strings.dart';
import 'package:filmexplore/controllers/localization_controller.dart';

/// Custom AppBar widget
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool isSearching;
  final TextEditingController? searchController;
  final ValueChanged<String>? onSearchChanged;
  final VoidCallback? onSearchToggle;
  final VoidCallback? onCalendarPressed;
  final List<Widget>? actions;

  const CustomAppBar({
    Key? key,
    required this.title,
    this.isSearching = false,
    this.searchController,
    this.onSearchChanged,
    this.onSearchToggle,
    this.onCalendarPressed,
    this.actions,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final localization = Get.find<LocalizationController>();

    return AppBar(
      leading: Builder(
        builder: (context) => IconButton(
          onPressed: () => Scaffold.of(context).openDrawer(),
          icon: const Icon(Icons.menu_rounded, color: ProjectColors.textPrimary),
        ),
      ),
      actions: [
        if (!isSearching && onSearchToggle != null)
          IconButton(
            onPressed: onSearchToggle,
            icon: const Icon(Icons.search_rounded, color: ProjectColors.textPrimary),
          ),
        if (isSearching && onSearchToggle != null)
          IconButton(
            onPressed: onSearchToggle,
            icon: const Icon(Icons.close, color: ProjectColors.textPrimary),
          ),
        if (onCalendarPressed != null)
          IconButton(
            onPressed: onCalendarPressed,
            icon: const Icon(Icons.calendar_month_rounded, color: ProjectColors.textPrimary),
          ),
        ...?actions,
      ],
      title: isSearching ? _buildSearchField(localization) : _buildTitle(title),
      elevation: 0,
      backgroundColor: ProjectColors.surface,
    );
  }

  Widget _buildTitle(String titleText) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: const [Color(0xFF8B5CF6), Color(0xFF22D3EE)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ).createShader(bounds),
      child: Obx(
        () => Text(
          titleText,
          style: GoogleFonts.plusJakartaSans(
            fontSize: AppConstants.fontSizeAppTitle,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildSearchField(LocalizationController localization) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: ProjectColors.surfaceHigh,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        border: Border.all(color: ProjectColors.border, width: 1),
      ),
      child: Obx(
        () => TextField(
          controller: searchController,
          autofocus: true,
          style: GoogleFonts.roboto(
            color: ProjectColors.textPrimary,
            fontSize: AppConstants.fontSizeMedium,
          ),
          decoration: InputDecoration(
            hintText: localization.translate(AppStrings.searchHint),
            hintStyle: GoogleFonts.roboto(
              color: ProjectColors.textSecondary,
              fontSize: AppConstants.fontSizeMedium,
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: AppConstants.appPadding,
              vertical: AppConstants.smallPadding,
            ),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: ProjectColors.textSecondary,
              size: AppConstants.iconSizeMedium,
            ),
          ),
          onChanged: onSearchChanged,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
