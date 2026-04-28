import 'package:dio/dio.dart';

// // Use the Platzi Fake Store API
// const String BASE_URL = 'https://api.escuelajs.co/';
// Use Route API temporarily
const String BASE_URL = 'https://ecommerce.routemisr.com/api/v1/';
const String LOGIN_ENDPOINT_URL = 'auth/signin';
const String REGISTER_ENDPOINT_URL = 'auth/signup';
const String ALL_PRODUCTS_ENDPOINT_URL = 'products';
const String ALL_CATEGORIES_ENDPOINT_URL = 'categories';
const String FAVORITES_ENDPOINT_URL = 'wishlist';
const String PROFILE_UPDATE_ENDPOINT_URL = 'users/updateMe';

class DioHelper {
  static final dio = Dio(BaseOptions(baseUrl: BASE_URL));

  static Future<Response<dynamic>> login(String email, String password) {
    return dio.post(
      LOGIN_ENDPOINT_URL,
      data: {'email': email, 'password': password},
    );
  }

  static Future<Response<dynamic>> register(
    String name,
    String email,
    String password,
    String passwordConfirmation,
    String phone,
  ) {
    return dio.post(
      REGISTER_ENDPOINT_URL,
      data: {
        'name': name,
        'email': email,
        'password': password,
        'rePassword': passwordConfirmation,
        'phone': phone,
      },
    );
  }

  static Future<Response<dynamic>> updateProfile(
    String userToken,
    String name,
    String email,
    String phone,
  ) {
    return dio.put(
      PROFILE_UPDATE_ENDPOINT_URL,
      options: Options(headers: {'token': userToken}),
      data: {'name': name, 'email': email, 'phone': phone},
    );
  }

  static Future<Response<dynamic>> getAllProducts() {
    return dio.get(ALL_PRODUCTS_ENDPOINT_URL);
  }

  static Future<Response<dynamic>> getAllCategories() {
    return dio.get(ALL_CATEGORIES_ENDPOINT_URL);
  }

  static Future<Response<dynamic>> addToFavorites(
    String userToken,
    String productId,
  ) {
    return dio.post(
      FAVORITES_ENDPOINT_URL,
      options: Options(headers: {'token': userToken}),
      data: {'productId': productId},
    );
  }

  static Future<Response<dynamic>> removeFromFavorites(
    String userToken,
    String productId,
  ) {
    return dio.delete(
      '$FAVORITES_ENDPOINT_URL/$productId',
      options: Options(headers: {'token': userToken}),
    );
  }

  static Future<Response<dynamic>> getFavorites(String userToken) {
    return dio.get(
      FAVORITES_ENDPOINT_URL,
      options: Options(headers: {'token': userToken}),
    );
  }
}
