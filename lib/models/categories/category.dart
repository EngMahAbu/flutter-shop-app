class Category {
  late final String id;
  late final String name;
  late final String slug;
  late final String image;
  late final String createdAt;
  late final String updatedAt;

  Category.fromJson(Map<String, dynamic> json) {
    id = json['_id'];
    name = json['name'];
    slug = json['slug'];
    image = json['image'];
    createdAt = json['createdAt'];
    updatedAt = json['updatedAt'];
  }

  static List<Category> mapList(List<dynamic> jsonMap) {
    List<Category> mappedList = [];
    mappedList = jsonMap.map((entry) => Category.fromJson(entry)).toList();
    return mappedList;
  }
}
