import 'package:equatable/equatable.dart';
import 'package:filmexplore/core/state/load_status.dart';
import 'package:filmexplore/features/movies/data/models/genre.dart';
import 'package:filmexplore/features/movies/data/movie_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GenreSelectionState extends Equatable {
  const GenreSelectionState({
    this.status = LoadStatus.initial,
    this.genres = const [],
    this.selected = const {},
  });

  final LoadStatus status;
  final List<Genre> genres;
  final Set<int> selected;

  bool get canContinue => selected.isNotEmpty;

  GenreSelectionState copyWith({LoadStatus? status, List<Genre>? genres, Set<int>? selected}) {
    return GenreSelectionState(
      status: status ?? this.status,
      genres: genres ?? this.genres,
      selected: selected ?? this.selected,
    );
  }

  @override
  List<Object?> get props => [status, genres, selected];
}

/// Tür listesini kullanıcının dilinde yükler ve seçimleri tutar.
/// Kaydetme işini UI, `SettingsCubit` üzerinden yapar.
class GenreSelectionCubit extends Cubit<GenreSelectionState> {
  GenreSelectionCubit(this._repository, {List<int> initial = const []})
      : super(GenreSelectionState(selected: initial.toSet()));

  final MovieRepository _repository;

  Future<void> load() async {
    emit(state.copyWith(status: LoadStatus.loading));
    try {
      final genres = await _repository.genres();
      if (!isClosed) emit(state.copyWith(status: LoadStatus.success, genres: genres));
    } catch (_) {
      if (!isClosed) emit(state.copyWith(status: LoadStatus.failure));
    }
  }

  void toggle(int id) {
    final next = {...state.selected};
    if (!next.remove(id)) next.add(id);
    emit(state.copyWith(selected: next));
  }
}
