import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../controllers/category_controller.dart';
import '../controllers/localization_controller.dart';

class CategoryService {
  static const String apiKey = '***REMOVED***';
  static const String baseUrl = 'https://api.themoviedb.org/3';

  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      contentType: 'application/json',
    ),
  );

  static Future<void> fetchCategories(CategoryController controller) async {
    try {
      controller.isLoading.value = true;

      // Kullanıcının seçili dilini al
      final localizationController = Get.find<LocalizationController>();
      final language = localizationController.currentLanguageCode.value;

      final url = '/genre/movie/list?api_key=$apiKey&language=$language';
      final response = await _dio.get(url);

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data as Map<String, dynamic>?;
        final genres = data?['genres'];

        if (genres is List && genres.isNotEmpty) {
          final categories = genres
              .map((e) {
                try {
                  return CategoryModel.fromJson(e as Map<String, dynamic>);
                } catch (e) {
                  print('Kategori parse hatası: $e');
                  return null;
                }
              })
              .whereType<CategoryModel>()
              .toList();
          controller.setCategories(categories);
        }
      }
    } on DioException catch (e) {
      print('fetchCategories Dio hatası: ${e.message}');
    } catch (e) {
      print('fetchCategories genel hatası: $e');
    } finally {
      controller.isLoading.value = false;
    }
  }
}
