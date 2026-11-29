import 'package:bloc_test/bloc_test.dart';
import 'package:filmexplore/core/network/tmdb_client.dart';
import 'package:filmexplore/core/state/load_status.dart';
import 'package:filmexplore/features/movies/data/models/movie.dart';
import 'package:filmexplore/features/movies/data/movie_repository.dart';
import 'package:filmexplore/features/search/presentation/cubit/search_cubit.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeRepository extends MovieRepository {
  _FakeRepository() : super(TmdbClient());

  int calls = 0;

  @override
  Future<List<Movie>> search(String query) async {
    calls++;
    return [Movie(id: 1, title: 'Result for $query')];
  }
}

void main() {
  late _FakeRepository repository;

  setUp(() => repository = _FakeRepository());

  blocTest<SearchCubit, SearchState>(
    'short queries stay idle without hitting the API',
    build: () => SearchCubit(repository),
    act: (cubit) => cubit.onQueryChanged('a'),
    expect: () => [const SearchState(query: 'a')],
    verify: (_) => expect(repository.calls, 0),
  );

  blocTest<SearchCubit, SearchState>(
    'debounces typing and only searches the last query',
    build: () => SearchCubit(repository),
    act: (cubit) {
      cubit
        ..onQueryChanged('du')
        ..onQueryChanged('dun')
        ..onQueryChanged('dune');
    },
    wait: const Duration(milliseconds: 600),
    skip: 3,
    expect: () => [
      const SearchState(
        query: 'dune',
        status: LoadStatus.success,
        results: [Movie(id: 1, title: 'Result for dune')],
      ),
    ],
    verify: (_) => expect(repository.calls, 1),
  );
}
