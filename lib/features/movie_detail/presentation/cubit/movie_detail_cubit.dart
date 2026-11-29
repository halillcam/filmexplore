import 'package:filmexplore/core/state/data_cubit.dart';
import 'package:filmexplore/features/movies/data/models/movie_detail.dart';
import 'package:filmexplore/features/movies/data/movie_repository.dart';

class MovieDetailCubit extends DataCubit<MovieDetail> {
  MovieDetailCubit(this._repository, this.movieId);

  final MovieRepository _repository;
  final int movieId;

  @override
  Future<MovieDetail> fetch() => _repository.detail(movieId);
}
