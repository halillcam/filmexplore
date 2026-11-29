import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/widgets/app_network_image.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/watchlist/presentation/cubit/watchlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Arka plan görselli, kaydırınca küçülen üst bar + izleme listesi butonu.
class DetailAppBar extends StatelessWidget {
  const DetailAppBar({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context) {
    final background = context.theme.scaffoldBackgroundColor;
    return SliverAppBar(
      pinned: true,
      expandedHeight: 260,
      backgroundColor: background,
      leading: const _CircleButton(child: BackButton(color: Colors.white)),
      actions: [_WatchlistButton(movie: movie)],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          fit: StackFit.expand,
          children: [
            AppNetworkImage(
              url: ImageUrls.backdrop(movie.backdropPath) ?? ImageUrls.poster(movie.posterPath),
              width: MediaQuery.sizeOf(context).width,
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0, 0.35, 1],
                  colors: [Colors.black54, Colors.transparent, background],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WatchlistButton extends StatelessWidget {
  const _WatchlistButton({required this.movie});

  final Movie movie;

  Future<void> _toggle(BuildContext context) async {
    final l10n = context.l10n;
    final added = await context.read<WatchlistCubit>().toggle(movie);
    if (context.mounted) {
      context.showSnack(added ? l10n.addedToWatchlist : l10n.removedFromWatchlist);
    }
  }

  @override
  Widget build(BuildContext context) {
    final saved = context.select<WatchlistCubit, bool>((c) => c.contains(movie.id));
    return _CircleButton(
      child: IconButton(
        tooltip: saved ? context.l10n.inWatchlist : context.l10n.addToWatchlist,
        onPressed: () => _toggle(context),
        icon: Icon(
          saved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
          color: saved ? context.colors.primary : Colors.white,
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: DecoratedBox(
        decoration: const BoxDecoration(color: Colors.black38, shape: BoxShape.circle),
        child: child,
      ),
    );
  }
}
