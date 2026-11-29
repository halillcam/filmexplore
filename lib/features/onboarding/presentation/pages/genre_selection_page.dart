import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/routes/app_navigation.dart';
import 'package:filmexplore/core/routes/app_routes.dart';
import 'package:filmexplore/core/widgets/state_views.dart';
import 'package:filmexplore/features/onboarding/presentation/cubit/genre_selection_cubit.dart';
import 'package:filmexplore/features/onboarding/presentation/widgets/genre_chips.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Kişisel öneriler için tür seçimi. İlk kurulumda ve ayarlardan açılır.
class GenreSelectionPage extends StatelessWidget {
  const GenreSelectionPage({super.key, required this.mode});

  final GenreSelectionMode mode;

  Future<void> _save(BuildContext context) async {
    final selected = context.read<GenreSelectionCubit>().state.selected.toList();
    await context.read<SettingsCubit>().setSelectedGenres(selected);
    if (!context.mounted) return;
    if (mode == GenreSelectionMode.edit) {
      Navigator.of(context).pop();
    } else {
      context.goToShell();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = mode == GenreSelectionMode.edit;
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: isEdit,
        title: Text(context.l10n.genresTitle),
      ),
      body: BlocBuilder<GenreSelectionCubit, GenreSelectionState>(
        builder: (context, state) {
          if (state.status.isLoading) return const LoadingView();
          if (state.status.isFailure) {
            return ErrorView(onRetry: context.read<GenreSelectionCubit>().load);
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
                child: Text(
                  context.l10n.genresSubtitle,
                  style: context.text.bodyMedium
                      ?.copyWith(color: context.colors.onSurfaceVariant),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: GenreChips(
                    genres: state.genres,
                    selected: state.selected,
                    onToggle: context.read<GenreSelectionCubit>().toggle,
                  ),
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    children: [
                      Text(
                        context.l10n.genresSelectedCount(state.selected.length),
                        style: context.text.bodySmall
                            ?.copyWith(color: context.colors.onSurfaceVariant),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      FilledButton(
                        onPressed: state.canContinue ? () => _save(context) : null,
                        child: Text(isEdit ? context.l10n.save : context.l10n.continueButton),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
