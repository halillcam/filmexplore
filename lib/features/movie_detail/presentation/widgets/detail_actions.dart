import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/utils/link_opener.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/schedule/presentation/cubit/schedule_cubit.dart';
import 'package:filmexplore/features/schedule/presentation/widgets/schedule_picker.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Fragman ve takvime ekleme butonları.
class DetailActions extends StatelessWidget {
  const DetailActions({super.key, required this.movie, this.trailerKey});

  final Movie movie;
  final String? trailerKey;

  Future<void> _addToCalendar(BuildContext context) async {
    final l10n = context.l10n;
    final at = await pickScheduleDateTime(context);
    if (at == null || !context.mounted) return;

    final result = await context.read<ScheduleCubit>().add(
          movie: movie,
          at: at,
          notificationsEnabled: context.read<SettingsCubit>().state.notificationsEnabled,
          reminderTitle: l10n.reminderTitle,
          reminderBody: l10n.reminderBody(movie.title),
        );
    if (!context.mounted) return;
    context.showSnack(
      result == ScheduleResult.permissionDenied
          ? l10n.notificationPermissionDenied
          : l10n.scheduledSuccess(movie.title, context.formatDateTime(at)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheduled = context.select<ScheduleCubit, bool>((c) => c.contains(movie.id));
    final key = trailerKey;

    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xl, AppSpacing.lg, 0),
      child: Row(
        children: [
          Expanded(
            child: FilledButton.icon(
              onPressed: key == null
                  ? null
                  : () => openExternalLink(context, AppConstants.youtubeUrl(key)),
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(l10n.watchTrailer, overflow: TextOverflow.ellipsis),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: () => _addToCalendar(context),
              icon: Icon(scheduled ? Icons.event_available_rounded : Icons.event_rounded),
              label: Text(
                scheduled ? l10n.inCalendar : l10n.addToCalendar,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
