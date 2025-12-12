import 'package:shared_preferences/shared_preferences.dart';

class CategoryLocalService {
  static Future<void> saveSelectedCategories(List<int> ids) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('selected_categories', ids.map((e) => e.toString()).toList());
    await prefs.setBool('categories_selected', true);
  }

  static Future<List<int>> getSelectedCategories() async {
    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('selected_categories') ?? [];
    return list.map((e) => int.tryParse(e) ?? 0).where((e) => e != 0).toList();
  }
}
