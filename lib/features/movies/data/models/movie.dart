import 'package:equatable/equatable.dart';

/// Listelerde kullanılan özet film modeli.
class Movie extends Equatable {
  const Movie({
    required this.id,
    required this.title,
    this.posterPath,
    this.backdropPath,
    this.overview = '',
    this.releaseDate,
    this.voteAverage = 0,
    this.genreIds = const [],
  });

  factory Movie.fromJson(Map<String, dynamic> json) => Movie(
        id: json['id'] as int,
        title: (json['title'] ?? json['original_title'] ?? '') as String,
        posterPath: json['poster_path'] as String?,
        backdropPath: json['backdrop_path'] as String?,
        overview: (json['overview'] as String?) ?? '',
        releaseDate: _parseDate(json['release_date'] as String?),
        voteAverage: (json['vote_average'] as num?)?.toDouble() ?? 0,
        genreIds: (json['genre_ids'] as List?)?.whereType<int>().toList() ?? const [],
      );

  final int id;
  final String title;
  final String? posterPath;
  final String? backdropPath;
  final String overview;
  final DateTime? releaseDate;
  final double voteAverage;
  final List<int> genreIds;

  int? get year => releaseDate?.year;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'poster_path': posterPath,
        'backdrop_path': backdropPath,
        'overview': overview,
        'release_date': releaseDate?.toIso8601String().substring(0, 10),
        'vote_average': voteAverage,
        'genre_ids': genreIds,
      };

  static DateTime? _parseDate(String? value) =>
      value == null || value.isEmpty ? null : DateTime.tryParse(value);

  /// TMDB listesini güvenli şekilde parse eder; bozuk kayıtları atlar.
  static List<Movie> listFrom(dynamic results) {
    if (results is! List) return const [];
    final movies = <Movie>[];
    for (final item in results) {
      if (item is Map<String, dynamic> && item['id'] is int) {
        movies.add(Movie.fromJson(item));
      }
    }
    return movies;
  }

  @override
  List<Object?> get props => [id];
}
