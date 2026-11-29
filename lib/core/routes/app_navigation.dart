import 'package:filmexplore/core/routes/app_routes.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:flutter/widgets.dart';

/// Tip güvenli navigasyon kısayolları.
extension AppNavigation on BuildContext {
  void openMovie(Movie movie) =>
      Navigator.of(this).pushNamed(AppRoutes.movieDetail, arguments: movie);

  void openActor(int personId) =>
      Navigator.of(this).pushNamed(AppRoutes.actor, arguments: personId);

  void goToShell() =>
      Navigator.of(this).pushNamedAndRemoveUntil(AppRoutes.shell, (_) => false);
}
