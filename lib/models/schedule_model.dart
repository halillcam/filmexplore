class ScheduleModel {
  final String movieKey;
  final int? movieId;
  final String title;
  final String? posterPath;
  final String? overview;
  final String? releaseDate;
  final double? voteAverage;
  final DateTime scheduledDate;
  bool isWatched;

  ScheduleModel({
    required this.movieKey,
    this.movieId,
    required this.title,
    this.posterPath,
    this.overview,
    this.releaseDate,
    this.voteAverage,
    required this.scheduledDate,
    this.isWatched = false,
  });
}
