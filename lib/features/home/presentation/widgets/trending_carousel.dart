import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/routes/app_navigation.dart';
import 'package:filmexplore/core/widgets/app_network_image.dart';
import 'package:filmexplore/core/widgets/rating_badge.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/onboarding/presentation/widgets/page_dots.dart';
import 'package:flutter/material.dart';

/// Ana sayfanın üstündeki büyük, kaydırmalı öne çıkan filmler.
class TrendingCarousel extends StatefulWidget {
  const TrendingCarousel({super.key, required this.movies});

  final List<Movie> movies;

  @override
  State<TrendingCarousel> createState() => _TrendingCarouselState();
}

class _TrendingCarouselState extends State<TrendingCarousel> {
  final _controller = PageController(viewportFraction: 0.86);
  int _page = 0;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.movies.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        SizedBox(
          height: AppSizes.heroCarouselHeight,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.movies.length,
            onPageChanged: (page) => setState(() => _page = page),
            itemBuilder: (_, index) => _HeroCard(movie: widget.movies[index]),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        PageDots(count: widget.movies.length, index: _page),
      ],
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(AppSpacing.radiusXl);
    final width = MediaQuery.sizeOf(context).width * 0.86;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      child: GestureDetector(
        onTap: () => context.openMovie(movie),
        child: ClipRRect(
          borderRadius: radius,
          child: Stack(
            fit: StackFit.expand,
            children: [
              AppNetworkImage(
                url: ImageUrls.poster(movie.posterPath, size: 'w500'),
                width: width,
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: [0.45, 1],
                    colors: [Colors.transparent, Color(0xE6000000)],
                  ),
                ),
              ),
              Positioned(
                left: AppSpacing.lg,
                right: AppSpacing.lg,
                bottom: AppSpacing.lg,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    RatingBadge(rating: movie.voteAverage, onImage: true),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      movie.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.text.headlineSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (movie.year != null)
                      Text(
                        '${movie.year}',
                        style: context.text.bodyMedium?.copyWith(color: Colors.white70),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
