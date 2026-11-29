import 'package:equatable/equatable.dart';
import 'package:filmexplore/features/movies/data/models/genre.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';

/// Detay ekranı için genişletilmiş film modeli.
class MovieDetail extends Equatable {
  const MovieDetail({
    required this.movie,
    this.tagline = '',
    this.runtime,
    this.genres = const [],
    this.trailerKey,
    this.cast = const [],
    this.providers,
  });

  factory MovieDetail.fromJson(Map<String, dynamic> json, {required String region}) {
    return MovieDetail(
      movie: Movie.fromJson(json),
      tagline: (json['tagline'] as String?) ?? '',
      runtime: json['runtime'] as int?,
      genres: Genre.listFrom(json['genres']),
      trailerKey: _trailerKey(json['videos']),
      cast: CastMember.listFrom((json['credits'] as Map?)?['cast']),
      providers: WatchProviders.fromResults(
        (json['watch/providers'] as Map?)?['results'],
        region: region,
      ),
    );
  }

  final Movie movie;
  final String tagline;
  final int? runtime;
  final List<Genre> genres;
  final String? trailerKey;
  final List<CastMember> cast;
  final WatchProviders? providers;

  static String? _trailerKey(dynamic videos) {
    final results = (videos as Map?)?['results'];
    if (results is! List) return null;
    final youtube = results
        .whereType<Map<String, dynamic>>()
        .where((v) => v['site'] == 'YouTube' && v['key'] is String)
        .toList();
    if (youtube.isEmpty) return null;
    final trailer = youtube.firstWhere(
      (v) => v['type'] == 'Trailer',
      orElse: () => youtube.first,
    );
    return trailer['key'] as String;
  }

  @override
  List<Object?> get props => [movie, runtime, trailerKey, cast.length];
}

class CastMember extends Equatable {
  const CastMember({
    required this.id,
    required this.name,
    this.character = '',
    this.profilePath,
  });

  factory CastMember.fromJson(Map<String, dynamic> json) => CastMember(
        id: json['id'] as int,
        name: (json['name'] as String?) ?? '',
        character: (json['character'] as String?) ?? '',
        profilePath: json['profile_path'] as String?,
      );

  final int id;
  final String name;
  final String character;
  final String? profilePath;

  static List<CastMember> listFrom(dynamic list) {
    if (list is! List) return const [];
    return list
        .whereType<Map<String, dynamic>>()
        .where((e) => e['id'] is int)
        .map(CastMember.fromJson)
        .toList();
  }

  @override
  List<Object?> get props => [id];
}

/// JustWatch kaynaklı izleme platformları.
class WatchProviders extends Equatable {
  const WatchProviders({this.link, this.stream = const [], this.rent = const [], this.buy = const []});

  /// Kullanıcının bölgesine bakar, yoksa US verisine düşer.
  static WatchProviders? fromResults(dynamic results, {required String region}) {
    if (results is! Map) return null;
    final data = (results[region] ?? results['US']) as Map<String, dynamic>?;
    if (data == null) return null;
    final providers = WatchProviders(
      link: data['link'] as String?,
      stream: WatchProvider.listFrom(data['flatrate']),
      rent: WatchProvider.listFrom(data['rent']),
      buy: WatchProvider.listFrom(data['buy']),
    );
    return providers.isEmpty ? null : providers;
  }

  final String? link;
  final List<WatchProvider> stream;
  final List<WatchProvider> rent;
  final List<WatchProvider> buy;

  bool get isEmpty => stream.isEmpty && rent.isEmpty && buy.isEmpty;

  @override
  List<Object?> get props => [link, stream, rent, buy];
}

class WatchProvider extends Equatable {
  const WatchProvider({required this.id, required this.name, this.logoPath});

  final int id;
  final String name;
  final String? logoPath;

  static List<WatchProvider> listFrom(dynamic list) {
    if (list is! List) return const [];
    return list
        .whereType<Map<String, dynamic>>()
        .where((e) => e['provider_id'] is int)
        .map(
          (e) => WatchProvider(
            id: e['provider_id'] as int,
            name: (e['provider_name'] as String?) ?? '',
            logoPath: e['logo_path'] as String?,
          ),
        )
        .toList();
  }

  @override
  List<Object?> get props => [id];
}
