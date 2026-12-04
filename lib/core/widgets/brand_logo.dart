import 'package:filmexplore/core/constants/app_assets.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:flutter/material.dart';

/// Filmexplore yazı logosu.
///
/// Logo koyu zemin için tasarlandı (beyaz + altın). Açık temada beyaz kısımlar
/// kaybolacağı için tek renk koyu gösterilir.
class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.height = 96});

  final double height;

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final width = height * AppAssets.wordmarkAspectRatio;
    final Widget image = Image.asset(
      AppAssets.wordmark,
      height: height,
      width: width,
      fit: BoxFit.contain,
      cacheWidth: (width * dpr).round(),
      semanticLabel: AppConstants.appName,
    );

    if (Theme.of(context).brightness == Brightness.dark) return image;
    return ColorFiltered(
      colorFilter: ColorFilter.mode(Theme.of(context).colorScheme.onSurface, BlendMode.srcIn),
      child: image,
    );
  }
}
