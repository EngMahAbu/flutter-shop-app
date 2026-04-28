import 'package:shop_app/models/auth/login_error_response.dart';
import 'package:shop_app/models/auth/login_success_response.dart';

abstract class RegisterStates {}

class RegisterInitialState extends RegisterStates {}

class RegisterLoadingState extends RegisterStates {}

class RegisterSuccessState extends RegisterStates {
  final AuthSuccessResponse response;

  RegisterSuccessState(this.response);
}

class RegisterErrorState extends RegisterStates {
  final AuthErrorResponse response;
  final String? errorMessage;

  RegisterErrorState(this.response, {this.errorMessage});
}

class PasswordVisibilityChangedState extends RegisterStates {}
