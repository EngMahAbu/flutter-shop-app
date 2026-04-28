import 'package:shop_app/models/auth/login_error_response.dart';
import 'package:shop_app/models/auth/login_success_response.dart';

abstract class LoginStates {}

class LoginInitialState extends LoginStates {}

class LoginLoadingState extends LoginStates {}

class LoginSuccessState extends LoginStates {
  final AuthSuccessResponse response;

  LoginSuccessState(this.response);
}

class LoginErrorState extends LoginStates {
  final AuthErrorResponse response;
  final String? errorMessage;

  LoginErrorState(this.response, {this.errorMessage});
}

class PasswordVisibilityChangedState extends LoginStates {}
