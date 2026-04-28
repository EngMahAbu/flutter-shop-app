import 'package:shop_app/models/favorites/favorite_product.dart';

class GetFavoritesResponse {
  late final String status;
  late final List<FavoriteProduct> products;

  GetFavoritesResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    products = GetFavoritesResponse.mapList(json['data']);
  }

  static List<FavoriteProduct> mapList(List<dynamic> jsonMap) {
    return jsonMap.map((entry) => FavoriteProduct.fromJson(entry)).toList();
  }
}
