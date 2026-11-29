import 'package:filmexplore/core/di/injection.dart';
import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:filmexplore/core/widgets/ad_banner.dart';
import 'package:filmexplore/features/home/presentation/cubit/home_cubit.dart';
import 'package:filmexplore/features/home/presentation/pages/home_page.dart';
import 'package:filmexplore/features/schedule/presentation/pages/schedule_page.dart';
import 'package:filmexplore/features/search/presentation/cubit/search_cubit.dart';
import 'package:filmexplore/features/search/presentation/pages/search_page.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_cubit.dart';
import 'package:filmexplore/features/settings/presentation/cubit/settings_state.dart';
import 'package:filmexplore/features/settings/presentation/pages/settings_page.dart';
import 'package:filmexplore/features/watchlist/presentation/pages/watchlist_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Alt navigasyonlu ana iskelet. Sekmeler ilk açıldıklarında oluşturulur
/// ve sonra durumları korunur.
class ShellPage extends StatelessWidget {
  const ShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.read<SettingsCubit>().state;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => HomeCubit(sl())..load(genreIds: settings.selectedGenreIds),
        ),
        BlocProvider(create: (_) => SearchCubit(sl())),
      ],
      child: const _ShellView(),
    );
  }
}

class _ShellView extends StatefulWidget {
  const _ShellView();

  @override
  State<_ShellView> createState() => _ShellViewState();
}

class _ShellViewState extends State<_ShellView> {
  static const _tabCount = 5;
  int _index = 0;
  final _visited = <int>{0};

  Widget _tab(int index) => switch (index) {
        0 => const HomePage(),
        1 => const SearchPage(),
        2 => const WatchlistPage(),
        3 => const SchedulePage(),
        _ => const SettingsPage(),
      };

  void _select(int index) {
    if (index == _index) return;
    setState(() {
      _index = index;
      _visited.add(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<SettingsCubit, SettingsState>(
      // Dil veya tür seçimi değişince ana sayfa yeni verilerle yüklenir.
      listenWhen: (a, b) =>
          a.language.code != b.language.code || a.selectedGenreIds != b.selectedGenreIds,
      listener: (context, state) =>
          context.read<HomeCubit>().load(genreIds: state.selectedGenreIds),
      child: Scaffold(
        body: IndexedStack(
          index: _index,
          children: [
            for (var i = 0; i < _tabCount; i++)
              _visited.contains(i) ? _tab(i) : const SizedBox.shrink(),
          ],
        ),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AdBanner(),
            NavigationBar(
              selectedIndex: _index,
              onDestinationSelected: _select,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.explore_outlined),
                  selectedIcon: const Icon(Icons.explore_rounded),
                  label: l10n.navHome,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.search_rounded),
                  label: l10n.navSearch,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.bookmark_border_rounded),
                  selectedIcon: const Icon(Icons.bookmark_rounded),
                  label: l10n.navWatchlist,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.event_note_outlined),
                  selectedIcon: const Icon(Icons.event_note_rounded),
                  label: l10n.navCalendar,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.settings_outlined),
                  selectedIcon: const Icon(Icons.settings_rounded),
                  label: l10n.navSettings,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
