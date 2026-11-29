import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/schedule/data/schedule_repository.dart';
import 'package:filmexplore/features/settings/data/settings_repository.dart';
import 'package:filmexplore/features/watchlist/data/watchlist_repository.dart';
import 'package:filmexplore/features/watchlist/presentation/cubit/watchlist_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('ScheduleRepository migrates legacy keys and removes them', () async {
    SharedPreferences.setMockInitialValues({
      'movie_date_abc': '2030-01-02T20:00:00.000',
      'movie_title_abc': 'Old Movie',
      'movie_id_abc': 42,
      'movie_watched_abc': true,
      'selected_language': 'tr',
    });
    final prefs = await SharedPreferences.getInstance();
    final repo = ScheduleRepository(prefs);

    await repo.migrateLegacy();
    final items = repo.load();

    expect(items.single.movie.id, 42);
    expect(items.single.movie.title, 'Old Movie');
    expect(items.single.watched, isTrue);
    expect(prefs.getKeys().where((k) => k.startsWith('movie_')), isEmpty);
    expect(prefs.getString('selected_language'), 'tr');
  });

  test('SettingsRepository reads legacy dark-mode flag', () async {
    SharedPreferences.setMockInitialValues({'isDarkMode': false});
    final repo = SettingsRepository(await SharedPreferences.getInstance());
    expect(repo.themeMode, ThemeMode.light);
  });

  test('WatchlistCubit toggles and persists', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final cubit = WatchlistCubit(WatchlistRepository(prefs));
    const movie = Movie(id: 5, title: 'Saved');

    expect(await cubit.toggle(movie), isTrue);
    expect(WatchlistRepository(prefs).load().single.title, 'Saved');
    expect(await cubit.toggle(movie), isFalse);
    expect(cubit.state, isEmpty);
    await cubit.close();
  });
}
