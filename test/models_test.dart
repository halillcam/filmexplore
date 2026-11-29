import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/data/models/movie_detail.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Movie', () {
    test('parses TMDB json and round-trips through toJson', () {
      final movie = Movie.fromJson(const {
        'id': 7,
        'title': 'Dune',
        'poster_path': '/p.jpg',
        'release_date': '2021-09-15',
        'vote_average': 7.8,
        'genre_ids': [878, 12],
      });

      expect(movie.year, 2021);
      expect(Movie.fromJson(movie.toJson()).title, 'Dune');
      expect(Movie.fromJson(movie.toJson()).releaseDate, DateTime(2021, 9, 15));
    });

    test('listFrom skips malformed entries', () {
      final list = Movie.listFrom([
        {'id': 1, 'title': 'A'},
        {'title': 'no id'},
        'garbage',
      ]);
      expect(list.map((m) => m.id), [1]);
    });
  });

  group('MovieDetail', () {
    test('picks YouTube trailer and regional providers with US fallback', () {
      final detail = MovieDetail.fromJson(const {
        'id': 1,
        'title': 'X',
        'runtime': 120,
        'videos': {
          'results': [
            {'site': 'Vimeo', 'type': 'Trailer', 'key': 'v'},
            {'site': 'YouTube', 'type': 'Teaser', 'key': 'teaser'},
            {'site': 'YouTube', 'type': 'Trailer', 'key': 'trailer'},
          ],
        },
        'watch/providers': {
          'results': {
            'US': {
              'link': 'https://jw',
              'flatrate': [
                {'provider_id': 8, 'provider_name': 'Netflix'},
              ],
            },
          },
        },
      }, region: 'TR');

      expect(detail.trailerKey, 'trailer');
      expect(detail.providers?.stream.single.name, 'Netflix');
      expect(detail.runtime, 120);
    });
  });
}
