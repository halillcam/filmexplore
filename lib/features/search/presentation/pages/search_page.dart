import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/widgets/state_views.dart';
import 'package:filmexplore/features/movies/presentation/widgets/movie_list_tile.dart';
import 'package:filmexplore/features/search/presentation/cubit/search_cubit.dart';
import 'package:filmexplore/features/search/presentation/widgets/search_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: SearchField(onChanged: context.read<SearchCubit>().onQueryChanged),
          ),
          const Expanded(child: _SearchBody()),
        ],
      ),
    );
  }
}

class _SearchBody extends StatelessWidget {
  const _SearchBody();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        if (state.isIdle) {
          return MessageView(
            icon: Icons.movie_filter_outlined,
            title: l10n.searchIdleTitle,
            subtitle: l10n.searchIdleSubtitle,
          );
        }
        if (state.status.isFailure) {
          return ErrorView(onRetry: context.read<SearchCubit>().retry);
        }
        if (state.status.isLoading && state.results.isEmpty) return const LoadingView();
        if (state.results.isEmpty) {
          return MessageView(
            icon: Icons.search_off_rounded,
            title: l10n.searchNoResultsTitle,
            subtitle: l10n.searchNoResultsSubtitle,
          );
        }
        return Stack(
          children: [
            ListView.builder(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              itemExtent: MovieListTile.height,
              itemCount: state.results.length,
              itemBuilder: (_, index) => MovieListTile(movie: state.results[index]),
            ),
            if (state.status.isLoading) const LinearProgressIndicator(minHeight: 2),
          ],
        );
      },
    );
  }
}
