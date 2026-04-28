import 'package:dio/dio.dart';

// // Use the Platzi Fake Store API
// const String BASE_URL = 'https://api.escuelajs.co/';
// Use Route API temporarily
const String BASE_URL = 'https://ecommerce.routemisr.com/api/v1/';
const String LOGIN_ENDPOINT_URL = 'auth/signin';
const String ALL_PRODUCTS_ENDPOINT_URL = 'products';
const String ALL_CATEGORIES_ENDPOINT_URL = 'categories';

class DioHelper {
  static final dio = Dio(BaseOptions(baseUrl: BASE_URL,));

  static Future<Response<dynamic>> login(String email, String password) {
    return dio.post(
      LOGIN_ENDPOINT_URL,
      data: {'email': email, 'password': password},
    );
  }

  static Future<Response<dynamic>> getAllProducts() {
    return dio.get(ALL_PRODUCTS_ENDPOINT_URL);
  }

  static Future<Response<dynamic>> getAllCategories() {
    return dio.get(ALL_CATEGORIES_ENDPOINT_URL);
  }
}
