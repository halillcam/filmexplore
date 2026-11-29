import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/state/data_state.dart';
import 'package:filmexplore/core/widgets/expandable_text.dart';
import 'package:filmexplore/core/widgets/section_header.dart';
import 'package:filmexplore/core/widgets/state_views.dart';
import 'package:filmexplore/features/actor/presentation/cubit/actor_cubit.dart';
import 'package:filmexplore/features/actor/presentation/widgets/actor_header.dart';
import 'package:filmexplore/features/movies/data/models/person.dart';
import 'package:filmexplore/features/movies/presentation/widgets/movie_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ActorPage extends StatelessWidget {
  const ActorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocBuilder<ActorCubit, DataState<Person>>(
        builder: (context, state) {
          final person = state.data;
          if (person == null) {
            return state.status.isFailure
                ? ErrorView(onRetry: context.read<ActorCubit>().load)
                : const LoadingView();
          }
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(child: ActorHeader(person: person)),
              SliverToBoxAdapter(child: SectionHeader(title: context.l10n.biography)),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                sliver: SliverToBoxAdapter(
                  child: ExpandableText(
                    person.biography.isEmpty ? context.l10n.noBiography : person.biography,
                    maxLines: 6,
                  ),
                ),
              ),
              if (person.movies.isNotEmpty) ...[
                SliverToBoxAdapter(child: SectionHeader(title: context.l10n.filmography)),
                SliverMovieGrid(movies: person.movies),
              ],
            ],
          );
        },
      ),
    );
  }
}
