import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/widgets/section_header.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/presentation/widgets/movie_poster_card.dart';
import 'package:flutter/material.dart';

/// Başlıklı, yatay kaydırılan film listesi. Liste boşsa hiç yer kaplamaz.
class MovieHorizontalList extends StatelessWidget {
  const MovieHorizontalList({
    super.key,
    required this.title,
    required this.movies,
    this.subtitleBuilder,
  });

  final String title;
  final List<Movie> movies;
  final String? Function(Movie movie)? subtitleBuilder;

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title),
        SizedBox(
          height: AppSizes.posterListHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            itemCount: movies.length,
            separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
            itemBuilder: (_, index) {
              final movie = movies[index];
              return MoviePosterCard(movie: movie, subtitle: subtitleBuilder?.call(movie));
            },
          ),
        ),
      ],
    );
  }
}
