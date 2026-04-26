import 'package:shop_app/models/login/login_error_response.dart';
import 'package:shop_app/models/login/login_success_response.dart';

abstract class LoginStates {}

class LoginInitialState extends LoginStates {}

class LoginLoadingState extends LoginStates {}

class LoginSuccessState extends LoginStates {
  final LoginSuccessResponse response;

  LoginSuccessState(this.response);
}

class LoginErrorState extends LoginStates {
  final LoginErrorResponse response;
  final String? errorMessage;

  LoginErrorState(this.response, {this.errorMessage});
}

class PasswordVisibilityChangedState extends LoginStates {}
