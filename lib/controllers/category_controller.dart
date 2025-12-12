import 'package:get/get.dart';

class CategoryModel {
  final int id;
  final String name;
  bool selected;

  CategoryModel({required this.id, required this.name, this.selected = false});

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
    );
  }
}

class CategoryController extends GetxController {
  var categories = <CategoryModel>[].obs;
  var isLoading = false.obs;

  void setCategories(List<CategoryModel> list) {
    categories.value = list;
  }

  void toggleCategory(int id) {
    final index = categories.indexWhere((c) => c.id == id);
    if (index != -1) {
      final updated = categories[index];
      updated.selected = !updated.selected;
      categories[index] = updated;
    }
  }

  List<int> get selectedCategoryIds =>
      categories.where((c) => c.selected).map((c) => c.id).toList();
}
