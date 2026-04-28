import 'package:shop_app/models/auth/user.dart';

class AuthSuccessResponse {
  String message = '';
  User user = User();
  String token = '';

  AuthSuccessResponse.fromMap(Map<String, dynamic> jsonMap) {
    message = jsonMap['message'];
    user = User.fromMap(jsonMap['user']);
    token = jsonMap['token'];
  }
}