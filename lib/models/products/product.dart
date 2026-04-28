class Product {
  late final int sold;
  late final List<dynamic> images;
  late final List<dynamic> subCategory;
  late final int ratingsQuantity;
  late final String id;
  late final String title;
  late final String slug;
  late final String description;
  late final int quantity;
  late final int price;
  late final int? priceAfterDiscount;
  late final String imageCover;
  late final Map<String, dynamic> category;
  late final Map<String, dynamic> brand;
  late final dynamic ratingsAverage;
  late final String createdAt;
  late final String updatedAt;
  late bool isFavorite;

  Product.fromJson(Map<String, dynamic> jsonMap) {
    sold = jsonMap['sold'];
    images = jsonMap['images'];
    subCategory = jsonMap['subcategory'];
    ratingsQuantity = jsonMap['ratingsQuantity'];
    id = jsonMap['id'];
    title = jsonMap['title'];
    slug = jsonMap['slug'];
    description = jsonMap['description'];
    quantity = jsonMap['quantity'];
    price = jsonMap['price'];
    priceAfterDiscount = jsonMap['priceAfterDiscount'];
    imageCover = jsonMap['imageCover'];
    category = jsonMap['category'];
    brand = jsonMap['brand'];
    ratingsAverage = jsonMap['ratingsAverage'];
    createdAt = jsonMap['createdAt'];
    updatedAt = jsonMap['updatedAt'];
    isFavorite = false;
  }

  static List<Product> mapList(List<dynamic> jsonList) {
    List<Product> mappedList = [];
    for (var entry in jsonList) {
      mappedList.add(Product.fromJson(entry));
    }
    return mappedList;
  }
}
