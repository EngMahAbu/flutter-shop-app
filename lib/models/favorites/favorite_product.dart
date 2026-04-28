// A reduced version of a product to be viewed in the favorites list
class FavoriteProduct {
  late final String id;
  late final String title;
  late final int price;
  late final int? priceAfterDiscount;
  late final String imageCover;
  late int indexInProductsList;

  FavoriteProduct.fromJson(Map<String, dynamic> jsonMap) {
    id = jsonMap['id'];
    title = jsonMap['title'];
    price = jsonMap['price'];
    priceAfterDiscount = jsonMap['priceAfterDiscount'];
    imageCover = jsonMap['imageCover'];
  }

  static List<FavoriteProduct> mapList(List<dynamic> jsonList) {
    List<FavoriteProduct> mappedList = [];
    for (var entry in jsonList) {
      mappedList.add(FavoriteProduct.fromJson(entry));
    }
    return mappedList;
  }
}
