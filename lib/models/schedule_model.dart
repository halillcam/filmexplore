class ScheduleModel {
  final String movieKey;
  final String title;
  final String? posterPath;
  final String? overview;
  final String? releaseDate;
  final double? voteAverage;
  final DateTime scheduledDate;
  bool isWatched;

  ScheduleModel({
    required this.movieKey,
    required this.title,
    this.posterPath,
    this.overview,
    this.releaseDate,
    this.voteAverage,
    required this.scheduledDate,
    this.isWatched = false,
  });
}
