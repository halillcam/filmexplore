import 'package:filmexplore/core/state/data_cubit.dart';
import 'package:filmexplore/features/movies/data/models/person.dart';
import 'package:filmexplore/features/movies/data/movie_repository.dart';

class ActorCubit extends DataCubit<Person> {
  ActorCubit(this._repository, this.personId);

  final MovieRepository _repository;
  final int personId;

  @override
  Future<Person> fetch() => _repository.person(personId);
}
