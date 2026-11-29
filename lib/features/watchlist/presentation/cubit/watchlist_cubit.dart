import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/watchlist/data/watchlist_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// İzleme listesi. State, en son eklenen başta olacak şekilde film listesidir.
class WatchlistCubit extends Cubit<List<Movie>> {
  WatchlistCubit(this._repository) : super(_repository.load());

  final WatchlistRepository _repository;

  bool contains(int movieId) => state.any((m) => m.id == movieId);

  /// Listede yoksa ekler, varsa çıkarır. Eklendiyse true döner.
  Future<bool> toggle(Movie movie) async {
    final exists = contains(movie.id);
    final updated = exists
        ? state.where((m) => m.id != movie.id).toList()
        : [movie, ...state];
    emit(List.unmodifiable(updated));
    await _repository.save(updated);
    return !exists;
  }

  Future<void> remove(int movieId) async {
    final updated = state.where((m) => m.id != movieId).toList();
    emit(List.unmodifiable(updated));
    await _repository.save(updated);
  }
}
