import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/widgets/ad_banner.dart';
import 'package:filmexplore/core/widgets/section_header.dart';
import 'package:filmexplore/core/widgets/state_views.dart';
import 'package:filmexplore/features/schedule/data/schedule_item.dart';
import 'package:filmexplore/features/schedule/presentation/cubit/schedule_cubit.dart';
import 'package:filmexplore/features/schedule/presentation/widgets/schedule_tile.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// İzleme takvimi: yaklaşanlar ve geçmiş/izlenenler ayrı bölümlerde.
class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  Future<void> _confirmClear(BuildContext context) async {
    final l10n = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.clearAllConfirmTitle),
        content: Text(l10n.clearAllConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: context.colors.error,
              minimumSize: const Size(88, 44),
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(l10n.confirmClear),
          ),
        ],
      ),
    );
    if ((ok ?? false) && context.mounted) await context.read<ScheduleCubit>().clearAll();
  }

  void _remove(BuildContext context, ScheduleItem item) {
    final cubit = context.read<ScheduleCubit>();
    final notificationsEnabled = context.read<SettingsCubit>().state.notificationsEnabled;
    cubit.remove(item.movie.id);
    context.showSnack(
      context.l10n.removedFromCalendar,
      action: SnackBarAction(
        label: context.l10n.undo,
        onPressed: () => cubit.restore(item, notificationsEnabled: notificationsEnabled),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocBuilder<ScheduleCubit, List<ScheduleItem>>(
      builder: (context, items) {
        final upcoming = items.where((i) => i.isUpcoming).toList();
        final past = items.where((i) => !i.isUpcoming).toList().reversed.toList();

        return Scaffold(
          appBar: AppBar(
            automaticallyImplyLeading: false,
            title: Text(l10n.calendarTitle),
            actions: [
              if (items.isNotEmpty)
                IconButton(
                  tooltip: l10n.clearAll,
                  onPressed: () => _confirmClear(context),
                  icon: const Icon(Icons.delete_sweep_outlined),
                ),
            ],
          ),
          bottomNavigationBar: const AdBanner(),
          body: items.isEmpty
              ? MessageView(
                  icon: Icons.event_note_outlined,
                  title: l10n.calendarEmptyTitle,
                  subtitle: l10n.calendarEmptySubtitle,
                )
              : CustomScrollView(
                  slivers: [
                    ..._section(context, l10n.calendarUpcoming, upcoming),
                    ..._section(context, l10n.calendarPast, past),
                    const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  ],
                ),
        );
      },
    );
  }

  List<Widget> _section(BuildContext context, String title, List<ScheduleItem> items) {
    if (items.isEmpty) return const [];
    return [
      SliverToBoxAdapter(child: SectionHeader(title: title)),
      SliverList.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return ScheduleTile(
            key: ValueKey(item.movie.id),
            item: item,
            onToggleWatched: () => context.read<ScheduleCubit>().toggleWatched(item.movie.id),
            onRemove: () => _remove(context, item),
          );
        },
      ),
    ];
  }
}
