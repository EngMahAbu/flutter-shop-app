import 'package:shop_app/models/login/user.dart';

class LoginSuccessResponse {
  String message = '';
  User user = User();
  String token = '';

  LoginSuccessResponse.fromMap(Map<String, dynamic> jsonMap) {
    message = jsonMap['message'];
    user = User.fromMap(jsonMap['user']);
    token = jsonMap['token'];
  }
}