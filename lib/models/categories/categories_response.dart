import 'category.dart';

class CategoriesResponse {
  late final int results;
  late final Map<String, dynamic> metadata;
  late final List<Category> categories;

  CategoriesResponse.fromJson(Map<String, dynamic> json) {
    results = json['results'];
    metadata = json['metadata'];
    categories = Category.mapList(json['data']);
  }
}
