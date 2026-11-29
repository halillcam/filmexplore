import 'package:equatable/equatable.dart';
import 'package:filmexplore/core/state/load_status.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';

class HomeState extends Equatable {
  const HomeState({
    this.status = LoadStatus.initial,
    this.trending = const [],
    this.forYou = const [],
    this.nowPlaying = const [],
    this.upcoming = const [],
    this.topRated = const [],
  });

  final LoadStatus status;
  final List<Movie> trending;
  final List<Movie> forYou;
  final List<Movie> nowPlaying;
  final List<Movie> upcoming;
  final List<Movie> topRated;

  bool get isEmpty =>
      trending.isEmpty && forYou.isEmpty && nowPlaying.isEmpty && upcoming.isEmpty && topRated.isEmpty;

  HomeState copyWith({
    LoadStatus? status,
    List<Movie>? trending,
    List<Movie>? forYou,
    List<Movie>? nowPlaying,
    List<Movie>? upcoming,
    List<Movie>? topRated,
  }) {
    return HomeState(
      status: status ?? this.status,
      trending: trending ?? this.trending,
      forYou: forYou ?? this.forYou,
      nowPlaying: nowPlaying ?? this.nowPlaying,
      upcoming: upcoming ?? this.upcoming,
      topRated: topRated ?? this.topRated,
    );
  }

  @override
  List<Object?> get props => [status, trending, forYou, nowPlaying, upcoming, topRated];
}
