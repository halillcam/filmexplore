import 'package:filmexplore/core/di/injection.dart';
import 'package:filmexplore/core/services/ad_service.dart';
import 'package:filmexplore/core/state/data_state.dart';
import 'package:filmexplore/core/widgets/state_views.dart';
import 'package:filmexplore/features/movie_detail/presentation/cubit/movie_detail_cubit.dart';
import 'package:filmexplore/features/movie_detail/presentation/widgets/cast_section.dart';
import 'package:filmexplore/features/movie_detail/presentation/widgets/detail_actions.dart';
import 'package:filmexplore/features/movie_detail/presentation/widgets/detail_app_bar.dart';
import 'package:filmexplore/features/movie_detail/presentation/widgets/detail_header.dart';
import 'package:filmexplore/features/movie_detail/presentation/widgets/overview_section.dart';
import 'package:filmexplore/features/movie_detail/presentation/widgets/watch_providers_section.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/data/models/movie_detail.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Film detayı. Listeden gelen özet bilgiyle üst kısım hemen çizilir,
/// ayrıntılar (oyuncular, platformlar, fragman) yüklendikçe eklenir.
class MovieDetailPage extends StatefulWidget {
  const MovieDetailPage({super.key, required this.movie});

  final Movie movie;

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends State<MovieDetailPage> {
  @override
  void initState() {
    super.initState();
    sl<AdService>().onDetailOpened();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MovieDetailCubit, DataState<MovieDetail>>(
        builder: (context, state) {
          final detail = state.data;
          // Detay geldiyse güncel (dile göre çevrilmiş) özet bilgiyi kullan.
          final movie = detail?.movie ?? widget.movie;
          return CustomScrollView(
            slivers: [
              DetailAppBar(movie: movie),
              SliverToBoxAdapter(child: DetailHeader(movie: movie, detail: detail)),
              SliverToBoxAdapter(child: DetailActions(movie: movie, trailerKey: detail?.trailerKey)),
              if (detail != null)
                SliverList.list(
                  children: [
                    OverviewSection(overview: movie.overview, tagline: detail.tagline),
                    CastSection(cast: detail.cast),
                    if (detail.providers != null)
                      WatchProvidersSection(providers: detail.providers!),
                    const SizedBox(height: 48),
                  ],
                )
              else if (state.status.isFailure)
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 320,
                    child: ErrorView(onRetry: context.read<MovieDetailCubit>().load),
                  ),
                )
              else
                const SliverToBoxAdapter(
                  child: SizedBox(height: 200, child: LoadingView()),
                ),
            ],
          );
        },
      ),
    );
  }
}
