import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/routes/app_navigation.dart';
import 'package:filmexplore/core/widgets/app_network_image.dart';
import 'package:filmexplore/core/widgets/rating_badge.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:flutter/material.dart';

/// Dikey listeler için yatay film satırı (arama sonuçları vb.).
class MovieListTile extends StatelessWidget {
  const MovieListTile({super.key, required this.movie, this.trailing});

  static const double height = 132;

  final Movie movie;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.openMovie(movie),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
        child: SizedBox(
          height: height - AppSpacing.lg,
          child: Row(
            children: [
              AppNetworkImage(
                url: ImageUrls.poster(movie.posterPath, size: 'w154'),
                width: 77,
                height: double.infinity,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Row(
                      children: [
                        if (movie.year != null)
                          Text(
                            '${movie.year}',
                            style: context.text.bodySmall
                                ?.copyWith(color: context.colors.onSurfaceVariant),
                          ),
                        if (movie.year != null) const SizedBox(width: AppSpacing.sm),
                        RatingBadge(rating: movie.voteAverage),
                      ],
                    ),
                    if (movie.overview.isNotEmpty) ...[
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        movie.overview,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.text.bodySmall
                            ?.copyWith(color: context.colors.onSurfaceVariant),
                      ),
                    ],
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ),
    );
  }
}
