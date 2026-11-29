import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

/// Ana sayfa yüklenirken gösterilen iskelet görünüm.
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.colors.surfaceContainerHigh;
    Widget box(double w, double h, {double r = AppSpacing.radiusMd}) => Container(
          width: w,
          height: h,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(r)),
        );

    return IgnorePointer(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        physics: const NeverScrollableScrollPhysics(),
        children: [
          box(120, 14),
          const SizedBox(height: AppSpacing.sm),
          box(240, 26),
          const SizedBox(height: AppSpacing.lg),
          box(double.infinity, AppSizes.heroCarouselHeight, r: AppSpacing.radiusXl),
          const SizedBox(height: AppSpacing.xl),
          box(160, 18),
          const SizedBox(height: AppSpacing.md),
          SizedBox(
            height: AppSizes.posterHeight,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 4,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
              itemBuilder: (_, _) => box(AppSizes.posterWidth, AppSizes.posterHeight),
            ),
          ),
        ],
      ),
    );
  }
}
