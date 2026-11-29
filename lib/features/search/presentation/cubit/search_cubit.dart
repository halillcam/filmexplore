import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:filmexplore/core/constants/app_constants.dart';
import 'package:filmexplore/core/state/load_status.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/data/movie_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchState extends Equatable {
  const SearchState({this.query = '', this.status = LoadStatus.initial, this.results = const []});

  final String query;
  final LoadStatus status;
  final List<Movie> results;

  bool get isIdle => query.trim().length < AppConstants.minSearchLength;

  @override
  List<Object?> get props => [query, status, results];
}

/// Yazarken arama: istekler debounce edilir, eski cevaplar yok sayılır.
class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._repository) : super(const SearchState());

  final MovieRepository _repository;
  Timer? _debounce;

  void onQueryChanged(String query) {
    _debounce?.cancel();
    final trimmed = query.trim();
    if (trimmed.length < AppConstants.minSearchLength) {
      emit(SearchState(query: query));
      return;
    }
    emit(SearchState(query: query, status: LoadStatus.loading, results: state.results));
    _debounce = Timer(AppConstants.searchDebounce, () => _search(query));
  }

  Future<void> retry() => _search(state.query);

  Future<void> _search(String query) async {
    try {
      final results = await _repository.search(query.trim());
      if (isClosed || query != state.query) return;
      emit(SearchState(query: query, status: LoadStatus.success, results: results));
    } catch (_) {
      if (isClosed || query != state.query) return;
      emit(SearchState(query: query, status: LoadStatus.failure));
    }
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
