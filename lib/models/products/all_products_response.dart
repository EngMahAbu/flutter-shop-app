import 'package:shop_app/models/products/product.dart';

class AllProductsResponse {
  late final int results;
  late final Map<String, dynamic> metadata;
  late final List<Product> products;

  AllProductsResponse.fromJson(Map<String, dynamic> jsonMap) {
    results = jsonMap['results'];
    metadata = jsonMap['metadata'];
    products = Product.mapList(jsonMap['data']);
  }
}
