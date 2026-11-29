import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/presentation/widgets/movie_poster_card.dart';
import 'package:flutter/material.dart';

/// Afiş ızgarası (sliver). Sütun sayısı ekran genişliğine göre ayarlanır.
class SliverMovieGrid extends StatelessWidget {
  const SliverMovieGrid({super.key, required this.movies});

  final List<Movie> movies;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      sliver: SliverGrid.builder(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 130,
          mainAxisSpacing: AppSpacing.lg,
          crossAxisSpacing: AppSpacing.md,
          childAspectRatio: 0.5,
        ),
        itemCount: movies.length,
        itemBuilder: (context, index) => LayoutBuilder(
          builder: (_, constraints) =>
              MoviePosterCard(movie: movies[index], width: constraints.maxWidth),
        ),
      ),
    );
  }
}
