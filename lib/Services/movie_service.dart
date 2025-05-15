import 'package:filmexplore/Services/moviedb.dart';
import 'package:dio/dio.dart';

abstract class IMovieService {
  Future<List<MovieDBService>?> getItemToService();
}
class MovieService extends IMovieService{
  final 
  @override
  Future<List<MovieDBService>?> getItemToService() {
  
    throw UnimplementedError();

  }

}
