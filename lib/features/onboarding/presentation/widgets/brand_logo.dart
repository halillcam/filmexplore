import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

/// Degrade "Filmexplore" yazısı ve ikon.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.size = 34});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            gradient: AppColors.brandGradient,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          ),
          child: Icon(Icons.movie_filter_rounded, color: Colors.white, size: size),
        ),
        const SizedBox(height: AppSpacing.md),
        ShaderMask(
          shaderCallback: AppColors.brandGradient.createShader,
          child: Text(
            AppConstants.appName,
            style: TextStyle(
              fontSize: size,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
              color: Colors.white,
            ),
          ),
        ),
      ],
    );
  }
}
