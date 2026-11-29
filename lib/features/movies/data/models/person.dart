import 'package:equatable/equatable.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';

/// Oyuncu detay modeli.
class Person extends Equatable {
  const Person({
    required this.id,
    required this.name,
    this.biography = '',
    this.birthday,
    this.placeOfBirth,
    this.knownFor,
    this.profilePath,
    this.movies = const [],
  });

  factory Person.fromJson(Map<String, dynamic> json, {List<Movie> movies = const []}) => Person(
        id: json['id'] as int,
        name: (json['name'] as String?) ?? '',
        biography: (json['biography'] as String?) ?? '',
        birthday: DateTime.tryParse((json['birthday'] as String?) ?? ''),
        placeOfBirth: json['place_of_birth'] as String?,
        knownFor: json['known_for_department'] as String?,
        profilePath: json['profile_path'] as String?,
        movies: movies,
      );

  final int id;
  final String name;
  final String biography;
  final DateTime? birthday;
  final String? placeOfBirth;
  final String? knownFor;
  final String? profilePath;
  final List<Movie> movies;

  @override
  List<Object?> get props => [id, movies.length];
}
