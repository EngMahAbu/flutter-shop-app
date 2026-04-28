import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/models/auth/login_error_response.dart';
import 'package:shop_app/models/auth/login_success_response.dart';
import 'package:shop_app/modules/login/cubit/login_states.dart';
import 'package:shop_app/shared/components/constants.dart';
import 'package:shop_app/shared/network/local/shared_preferences_helper.dart';
import 'package:shop_app/shared/network/remote/dio_helper.dart';

class LoginCubit extends Cubit<LoginStates> {
  LoginCubit() : super(LoginInitialState());

  static LoginCubit get(BuildContext context) => BlocProvider.of(context);

  bool hidePassword = true;

  void togglePassword() {
    hidePassword = !hidePassword;
    emit(PasswordVisibilityChangedState());
  }

  void loginUser(String email, String password) {
    emit(LoginLoadingState());
    DioHelper.login(email, password)
        .then((response) {
          SharedPreferencesHelper.setData(
            USER_TOKEN_KEY,
            response.data['token'],
          );
          emit(LoginSuccessState(AuthSuccessResponse.fromMap(response.data)));
        })
        .catchError((error) {
          if (error.response != null) {
            emit(
              LoginErrorState(AuthErrorResponse.fromMap(error.response.data)),
            );
          } else {
            LoginErrorState(AuthErrorResponse(), errorMessage: error.message);
          }
        });
  }
}
