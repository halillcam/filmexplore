import 'package:filmexplore/core/state/load_status.dart';
import 'package:filmexplore/features/home/presentation/cubit/home_state.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/data/movie_repository.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

/// Ana sayfa bölümlerini paralel yükler. Bir bölüm hata verirse diğerleri
/// yine gösterilir; hepsi başarısız olursa ekran hata durumuna geçer.
class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeState());

  final MovieRepository _repository;
  int _requestId = 0;

  Future<void> load({required List<int> genreIds, bool refresh = false}) async {
    final requestId = ++_requestId;
    if (!refresh || state.isEmpty) emit(state.copyWith(status: LoadStatus.loading));

    final results = await Future.wait([
      _safe(_repository.trending),
      _safe(() => _repository.forGenres(genreIds)),
      _safe(_repository.nowPlaying),
      _safe(_repository.upcoming),
      _safe(_repository.topRated),
    ]);
    // Dil değişimi gibi nedenlerle daha yeni bir istek başladıysa sonucu at.
    if (isClosed || requestId != _requestId) return;

    final next = HomeState(
      status: LoadStatus.success,
      trending: results[0] ?? const [],
      forYou: results[1] ?? const [],
      nowPlaying: results[2] ?? const [],
      upcoming: results[3] ?? const [],
      topRated: results[4] ?? const [],
    );
    final allFailed = results.every((r) => r == null);
    emit(allFailed ? state.copyWith(status: LoadStatus.failure) : next);
  }

  Future<List<Movie>?> _safe(Future<List<Movie>> Function() call) async {
    try {
      return await call();
    } catch (e) {
      debugPrint('Home section failed: $e');
      return null;
    }
  }
}
