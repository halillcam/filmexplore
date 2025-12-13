import 'package:get/get.dart';
import '../Services/category_local_service.dart';
import '../Services/personalized_movie_service.dart';
import '../models/movie.dart';

class PersonalizedMovieController extends GetxController {
  var personalizedMovies = <Movie>[].obs;
  var isLoading = false.obs;

  Future<void> loadPersonalizedMovies() async {
    try {
      isLoading.value = true;
      print('🔄 loadPersonalizedMovies() başladı...');

      final selectedCategories = await CategoryLocalService.getSelectedCategories();
      print('✅ SharedPrefs kategoriler: $selectedCategories');

      if (selectedCategories.isEmpty) {
        print('⚠️  Kategori yok! Size Özel gizlenecek');
        personalizedMovies.value = [];
        isLoading.value = false;
        return;
      }

      final movies = await PersonalizedMovieService.fetchTopRatedByCategories(selectedCategories);
      print('✅ API\'den gelen filmler: ${movies.length}');
      personalizedMovies.value = movies;
      isLoading.value = false;
    } catch (e) {
      print('❌ HATA: $e');
      isLoading.value = false;
    }
  }
}
