import 'package:filmexplore/core/constants/api_constants.dart';
import 'package:filmexplore/core/network/tmdb_client.dart';
import 'package:filmexplore/features/movies/data/models/genre.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/data/models/movie_detail.dart';
import 'package:filmexplore/features/movies/data/models/person.dart';

/// TMDB film verilerine tek erişim noktası. Hata durumunda `ApiException` fırlatır.
class MovieRepository {
  MovieRepository(this._client);

  final TmdbClient _client;

  String get _region => _client.language.region;

  Future<List<Movie>> trending() async {
    final json = await _client.get(ApiConstants.trending);
    return Movie.listFrom(json['results']);
  }

  Future<List<Movie>> nowPlaying() async {
    final json = await _client.get(ApiConstants.nowPlaying, query: {'region': _region});
    return Movie.listFrom(json['results']);
  }

  Future<List<Movie>> topRated() async {
    final json = await _client.get(ApiConstants.topRated);
    return Movie.listFrom(json['results']);
  }

  /// Bugünden sonra vizyona girecek filmler, tarihe göre sıralı.
  Future<List<Movie>> upcoming() async {
    final today = DateTime.now();
    final json = await _client.get(ApiConstants.discover, query: {
      'region': _region,
      'with_release_type': '2|3',
      'primary_release_date.gte': _date(today),
      'primary_release_date.lte': _date(today.add(const Duration(days: 120))),
      'sort_by': 'popularity.desc',
    });
    final movies = Movie.listFrom(json['results'])
      ..sort((a, b) => (a.releaseDate ?? today).compareTo(b.releaseDate ?? today));
    return movies;
  }

  /// Seçilen türlerden herhangi birine uyan, iyi puanlı popüler filmler.
  /// Tek istekle çalışır (`|` = VEYA).
  Future<List<Movie>> forGenres(List<int> genreIds) async {
    if (genreIds.isEmpty) return const [];
    final json = await _client.get(ApiConstants.discover, query: {
      'with_genres': genreIds.join('|'),
      'sort_by': 'popularity.desc',
      'vote_count.gte': 300,
      'vote_average.gte': 6.5,
    });
    return Movie.listFrom(json['results']);
  }

  Future<List<Movie>> search(String query) async {
    final json = await _client.get(ApiConstants.search, query: {
      'query': query,
      'include_adult': false,
    });
    return Movie.listFrom(json['results']);
  }

  Future<List<Genre>> genres() async {
    final json = await _client.get(ApiConstants.genres);
    return Genre.listFrom(json['genres']);
  }

  Future<MovieDetail> detail(int id) async {
    final json = await _client.get(ApiConstants.movie(id), query: {
      'append_to_response': 'videos,credits,watch/providers',
      // Fragman kullanıcının dilinde yoksa İngilizcesini de getir.
      'include_video_language': '${_client.language.code},en,null',
    });
    return MovieDetail.fromJson(json, region: _region);
  }

  Future<Person> person(int id) async {
    final results = await Future.wait([
      _client.get(ApiConstants.person(id)),
      _client.get(ApiConstants.personCredits(id)),
    ]);
    final credits = results[1]['cast'];
    final movies = Movie.listFrom(credits).where((m) => m.posterPath != null).toList();
    final popularity = <int, num>{
      if (credits is List)
        for (final c in credits.whereType<Map<String, dynamic>>())
          if (c['id'] is int) c['id'] as int: (c['popularity'] as num?) ?? 0,
    };
    movies.sort((a, b) => popularity[b.id]!.compareTo(popularity[a.id]!));
    final unique = {for (final m in movies) m.id: m}.values.take(30).toList();
    return Person.fromJson(results[0], movies: unique);
  }

  static String _date(DateTime d) => d.toIso8601String().substring(0, 10);
}
