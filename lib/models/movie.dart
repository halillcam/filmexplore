import 'watch_provider.dart';

class Movie {
  String? title;
  String? backDropPath;
  String? originalTitle;
  String? overview;
  String? posterPath;
  String? releaseDate;
  double? voteAverage;
  int? id;
  bool? adult;
  List<int>? genreIds;
  String? trailerKey; // YouTube trailer key
  List<Cast>? cast; // Film oyuncuları
  WatchProviders? watchProviders; // İzleme platformları

  Movie({
    this.title,
    this.backDropPath,
    this.originalTitle,
    this.overview,
    this.posterPath,
    this.releaseDate,
    this.voteAverage,
    this.id,
    this.adult,
    this.genreIds,
    this.trailerKey,
    this.cast,
    this.watchProviders,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    // Trailer bilgisi - güvenli parse
    String? trailerKey;
    try {
      if (json['videos'] != null && json['videos']['results'] != null) {
        final videos = json['videos']['results'] as List;
        if (videos.isNotEmpty) {
          final trailer = videos.firstWhere(
            (video) => video['type'] == 'Trailer' && video['site'] == 'YouTube',
            orElse: () => null,
          );
          if (trailer != null) {
            trailerKey = trailer['key'] as String?;
          }
        }
      }
    } catch (e) {
      print('Error parsing trailer: $e');
    }

    // Oyuncu bilgisi - güvenli parse
    List<Cast>? cast;
    try {
      if (json['credits'] != null && json['credits']['cast'] != null) {
        final castList = json['credits']['cast'] as List;
        // Oyuncu parse ederken hata olursa devam et
        cast = castList
            .take(10)
            .map((c) {
              try {
                return Cast.fromJson(c as Map<String, dynamic>);
              } catch (e) {
                print('Error parsing cast member: $e');
                return null;
              }
            })
            .whereType<Cast>()
            .toList();
      }
    } catch (e) {
      print('Error parsing cast: $e');
    }

    // Watch Providers bilgisi - güvenli parse
    WatchProviders? watchProviders;
    try {
      if (json['watch/providers'] != null && json['watch/providers']['results'] != null) {
        final results = json['watch/providers']['results'] as Map<String, dynamic>;
        // TR (Türkiye) için kontrol et, yoksa US (Amerika) kullan
        if (results['TR'] != null) {
          watchProviders = WatchProviders.fromJson(results['TR'] as Map<String, dynamic>);
        } else if (results['US'] != null) {
          watchProviders = WatchProviders.fromJson(results['US'] as Map<String, dynamic>);
        }
      }
    } catch (e) {
      print('Error parsing watch providers: $e');
    }

    return Movie(
      id: json['id'] as int?,
      title: json['title'] as String?,
      backDropPath: json['backdrop_path'] as String?,
      originalTitle: json['original_title'] as String?,
      overview: json['overview'] as String?,
      posterPath: json['poster_path'] as String?,
      releaseDate: json['release_date'] as String?,
      adult: json['adult'] as bool?,
      voteAverage: (json['vote_average'] as num?)?.toDouble(),
      genreIds: (json['genre_ids'] as List?)?.cast<int>(),
      trailerKey: trailerKey,
      cast: cast,
      watchProviders: watchProviders,
    );
  }
}

class Cast {
  int? id;
  String? name;
  String? character;
  String? profilePath;

  Cast({
    this.id,
    this.name,
    this.character,
    this.profilePath,
  });

  factory Cast.fromJson(Map<String, dynamic> json) {
    return Cast(
      id: json['id'] as int?,
      name: json['name'] as String?,
      character: json['character'] as String?,
      profilePath: json['profile_path'] as String?,
    );
  }
}
