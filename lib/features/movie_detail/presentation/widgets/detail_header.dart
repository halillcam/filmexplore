import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/widgets/app_network_image.dart';
import 'package:filmexplore/core/widgets/rating_badge.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/data/models/movie_detail.dart';
import 'package:flutter/material.dart';

/// Afiş, başlık, tarih/süre/puan ve türler.
class DetailHeader extends StatelessWidget {
  const DetailHeader({super.key, required this.movie, this.detail});

  final Movie movie;
  final MovieDetail? detail;

  @override
  Widget build(BuildContext context) {
    final muted = context.text.bodySmall?.copyWith(color: context.colors.onSurfaceVariant);
    final meta = <String>[
      if (movie.releaseDate != null) context.formatDate(movie.releaseDate!),
      if (detail?.runtime case final runtime? when runtime > 0)
        context.l10n.runtimeMinutes(runtime),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          AppNetworkImage(
            url: ImageUrls.poster(movie.posterPath),
            width: 110,
            height: 165,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          ),
          const SizedBox(width: AppSpacing.lg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  movie.title,
                  style: context.text.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: AppSpacing.sm),
                if (meta.isNotEmpty) Text(meta.join('  •  '), style: muted),
                const SizedBox(height: AppSpacing.sm),
                RatingBadge(rating: movie.voteAverage),
                if (detail?.genres.isNotEmpty ?? false) ...[
                  const SizedBox(height: AppSpacing.sm),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final genre in detail!.genres.take(3)) _GenreTag(name: genre.name),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GenreTag extends StatelessWidget {
  const _GenreTag({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.colors.primary.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 3),
        child: Text(
          name,
          style: context.text.labelSmall?.copyWith(
            color: context.colors.primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
