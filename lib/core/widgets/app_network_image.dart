import 'package:cached_network_image/cached_network_image.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';

/// Önbellekli ağ görseli.
///
/// Bellekteki görsel, ekranda kapladığı boyuta göre küçültülerek tutulur
/// (`memCacheWidth`); uzun listelerde bellek ve kare hızı için önemli.
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius = BorderRadius.zero,
    this.fallbackIcon = Icons.movie_outlined,
  });

  final String? url;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius borderRadius;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final placeholder = _Placeholder(icon: fallbackIcon);
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final cacheWidth = width == null ? null : (width! * dpr).round();

    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        width: width,
        height: height,
        child: url == null
            ? placeholder
            : CachedNetworkImage(
                imageUrl: url!,
                fit: fit,
                memCacheWidth: cacheWidth,
                fadeInDuration: const Duration(milliseconds: 180),
                placeholder: (_, _) => const _Placeholder(),
                errorWidget: (_, _, _) => placeholder,
              ),
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({this.icon});

  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.colors.surfaceContainerHigh,
      child: icon == null
          ? const SizedBox.expand()
          : Center(child: Icon(icon, color: context.colors.onSurfaceVariant)),
    );
  }
}
