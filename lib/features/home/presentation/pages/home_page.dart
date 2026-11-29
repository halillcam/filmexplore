import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/widgets/state_views.dart';
import 'package:filmexplore/features/home/presentation/cubit/home_cubit.dart';
import 'package:filmexplore/features/home/presentation/cubit/home_state.dart';
import 'package:filmexplore/features/home/presentation/widgets/home_header.dart';
import 'package:filmexplore/features/home/presentation/widgets/home_skeleton.dart';
import 'package:filmexplore/features/home/presentation/widgets/trending_carousel.dart';
import 'package:filmexplore/features/movies/presentation/widgets/movie_horizontal_list.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const int _heroCount = 6;

  Future<void> _refresh(BuildContext context) {
    final genres = context.read<SettingsCubit>().state.selectedGenreIds;
    return context.read<HomeCubit>().load(genreIds: genres, refresh: true);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      bottom: false,
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state.status.isLoading && state.isEmpty) return const HomeSkeleton();
          if (state.status.isFailure && state.isEmpty) {
            return ErrorView(onRetry: () => _refresh(context));
          }
          return RefreshIndicator(
            onRefresh: () => _refresh(context),
            child: CustomScrollView(
              slivers: [
                const SliverToBoxAdapter(child: HomeHeader()),
                SliverToBoxAdapter(
                  child: TrendingCarousel(movies: state.trending.take(_heroCount).toList()),
                ),
                SliverList.list(
                  children: [
                    MovieHorizontalList(title: l10n.sectionForYou, movies: state.forYou),
                    MovieHorizontalList(title: l10n.sectionNowPlaying, movies: state.nowPlaying),
                    MovieHorizontalList(
                      title: l10n.sectionUpcoming,
                      movies: state.upcoming,
                      subtitleBuilder: (m) =>
                          m.releaseDate == null ? null : context.formatDate(m.releaseDate!),
                    ),
                    MovieHorizontalList(
                      title: l10n.sectionTrending,
                      movies: state.trending.skip(_heroCount).toList(),
                    ),
                    MovieHorizontalList(title: l10n.sectionTopRated, movies: state.topRated),
                    const SizedBox(height: 32),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
