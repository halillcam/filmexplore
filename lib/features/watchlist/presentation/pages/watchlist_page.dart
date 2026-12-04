import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/widgets/ad_banner.dart';
import 'package:filmexplore/core/widgets/state_views.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/presentation/widgets/movie_grid.dart';
import 'package:filmexplore/features/watchlist/presentation/cubit/watchlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistPage extends StatelessWidget {
  const WatchlistPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(automaticallyImplyLeading: false, title: Text(l10n.watchlistTitle)),
      bottomNavigationBar: const AdBanner(),
      body: BlocBuilder<WatchlistCubit, List<Movie>>(
        builder: (context, movies) {
          if (movies.isEmpty) {
            return MessageView(
              icon: Icons.bookmark_border_rounded,
              title: l10n.watchlistEmptyTitle,
              subtitle: l10n.watchlistEmptySubtitle,
            );
          }
          return CustomScrollView(slivers: [SliverMovieGrid(movies: movies)]);
        },
      ),
    );
  }
}
