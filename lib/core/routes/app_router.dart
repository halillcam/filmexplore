import 'package:filmexplore/core/di/injection.dart';
import 'package:filmexplore/core/routes/app_routes.dart';
import 'package:filmexplore/features/actor/presentation/cubit/actor_cubit.dart';
import 'package:filmexplore/features/actor/presentation/pages/actor_page.dart';
import 'package:filmexplore/features/movie_detail/presentation/cubit/movie_detail_cubit.dart';
import 'package:filmexplore/features/movie_detail/presentation/pages/movie_detail_page.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/onboarding/presentation/cubit/genre_selection_cubit.dart';
import 'package:filmexplore/features/onboarding/presentation/pages/genre_selection_page.dart';
import 'package:filmexplore/features/onboarding/presentation/pages/language_page.dart';
import 'package:filmexplore/features/onboarding/presentation/pages/onboarding_page.dart';
import 'package:filmexplore/features/settings/data/settings_repository.dart';
import 'package:filmexplore/features/shell/presentation/pages/shell_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Rota adlarını sayfalara çevirir. Sayfaya özel cubit'ler burada oluşturulur
/// ve sayfa kapanınca otomatik kapatılır.
abstract final class AppRouter {
  /// İlk kurulum adımlarından hangisinin eksik olduğuna göre açılış rotası.
  static String initialRoute(SettingsRepository settings) {
    if (!settings.languageSelected) return AppRoutes.language;
    if (!settings.hasSeenOnboarding) return AppRoutes.onboarding;
    if (!settings.genresSelected) return AppRoutes.genreSelection;
    return AppRoutes.shell;
  }

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;
    final Widget page = switch (settings.name) {
      AppRoutes.language => const LanguagePage(),
      AppRoutes.onboarding =>
        OnboardingPage(mode: args is OnboardingMode ? args : OnboardingMode.firstRun),
      AppRoutes.genreSelection => _genreSelection(
          args is GenreSelectionMode ? args : GenreSelectionMode.onboarding,
        ),
      AppRoutes.movieDetail when args is Movie => BlocProvider(
          create: (_) => MovieDetailCubit(sl(), args.id)..load(),
          child: MovieDetailPage(movie: args),
        ),
      AppRoutes.actor when args is int => BlocProvider(
          create: (_) => ActorCubit(sl(), args)..load(),
          child: const ActorPage(),
        ),
      _ => const ShellPage(),
    };
    return MaterialPageRoute(builder: (_) => page, settings: settings);
  }

  static Widget _genreSelection(GenreSelectionMode mode) {
    return BlocProvider(
      create: (_) => GenreSelectionCubit(
        sl(),
        initial: sl<SettingsRepository>().selectedGenreIds,
      )..load(),
      child: GenreSelectionPage(mode: mode),
    );
  }
}
