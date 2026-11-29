import 'package:filmexplore/core/network/tmdb_client.dart';
import 'package:filmexplore/core/services/ad_service.dart';
import 'package:filmexplore/core/services/notification_service.dart';
import 'package:filmexplore/features/movies/data/movie_repository.dart';
import 'package:filmexplore/features/schedule/data/schedule_repository.dart';
import 'package:filmexplore/features/settings/data/settings_repository.dart';
import 'package:filmexplore/features/watchlist/data/watchlist_repository.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Servis bulucu. Cubit'ler burada değil, widget ağacında `BlocProvider` ile oluşturulur.
final GetIt sl = GetIt.instance;

Future<void> configureDependencies() async {
  final prefs = await SharedPreferences.getInstance();

  sl
    ..registerSingleton<SharedPreferences>(prefs)
    ..registerLazySingleton<TmdbClient>(TmdbClient.new)
    ..registerLazySingleton<NotificationService>(NotificationService.new)
    ..registerLazySingleton<AdService>(AdService.new)
    ..registerLazySingleton<MovieRepository>(() => MovieRepository(sl()))
    ..registerLazySingleton<SettingsRepository>(() => SettingsRepository(sl()))
    ..registerLazySingleton<WatchlistRepository>(() => WatchlistRepository(sl()))
    ..registerLazySingleton<ScheduleRepository>(() => ScheduleRepository(sl()));

  await sl<ScheduleRepository>().migrateLegacy();
}
