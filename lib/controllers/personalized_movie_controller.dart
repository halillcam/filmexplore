import 'package:get/get.dart';
import '../Services/category_local_service.dart';
import '../Services/personalized_movie_service.dart';
import '../models/movie.dart';

class PersonalizedMovieController extends GetxController {
  var personalizedMovies = <Movie>[].obs;
  var isLoading = false.obs;

  Future<void> loadPersonalizedMovies() async {
    isLoading.value = true;
    final selectedCategories = await CategoryLocalService.getSelectedCategories();
    final movies = await PersonalizedMovieService.fetchTopRatedByCategories(selectedCategories);
    personalizedMovies.value = movies;
    isLoading.value = false;
  }
}
