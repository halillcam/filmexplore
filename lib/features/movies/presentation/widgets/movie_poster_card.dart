import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/routes/app_navigation.dart';
import 'package:filmexplore/core/widgets/app_network_image.dart';
import 'package:filmexplore/core/widgets/rating_badge.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:flutter/material.dart';

/// Afiş + başlık + yıl kartı. Yatay listelerde ve ızgaralarda kullanılır.
class MoviePosterCard extends StatelessWidget {
  const MoviePosterCard({
    super.key,
    required this.movie,
    this.width = AppSizes.posterWidth,
    this.subtitle,
  });

  final Movie movie;
  final double width;

  /// Yıl yerine gösterilecek alt metin (ör. vizyon tarihi).
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSpacing.radiusMd);
    return SizedBox(
      width: width,
      child: InkWell(
        borderRadius: radius,
        onTap: () => context.openMovie(movie),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 2 / 3,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AppNetworkImage(
                    url: ImageUrls.poster(movie.posterPath),
                    width: width,
                    borderRadius: radius,
                  ),
                  Positioned(
                    top: AppSpacing.sm,
                    left: AppSpacing.sm,
                    child: RatingBadge(rating: movie.voteAverage, onImage: true),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              movie.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.text.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              subtitle ?? (movie.year?.toString() ?? ''),
              maxLines: 1,
              style: context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant),
            ),
          ],
        ),
      ),
    );
  }
}
