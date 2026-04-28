import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/models/auth/login_error_response.dart';
import 'package:shop_app/models/auth/login_success_response.dart';
import 'package:shop_app/modules/register/cubit/register_states.dart';
import 'package:shop_app/shared/components/constants.dart';
import 'package:shop_app/shared/network/local/shared_preferences_helper.dart';
import 'package:shop_app/shared/network/remote/dio_helper.dart';

class RegisterCubit extends Cubit<RegisterStates> {
  RegisterCubit() : super(RegisterInitialState());

  static RegisterCubit get(BuildContext context) => BlocProvider.of(context);

  bool hidePassword = true;
  bool hidePasswordConfirmation = true;

  void togglePassword() {
    hidePassword = !hidePassword;
    emit(PasswordVisibilityChangedState());
  }

  void togglePasswordConfirmation() {
    hidePasswordConfirmation = !hidePasswordConfirmation;
    emit(PasswordVisibilityChangedState());
  }

  void registerUser(
    String name,
    String email,
    String password,
    String passwordConfirmation,
    String phone,
  ) {
    emit(RegisterLoadingState());
    DioHelper.register(name, email, password, passwordConfirmation, phone)
        .then((response) {
          SharedPreferencesHelper.setData(
            USER_TOKEN_KEY,
            response.data['token'],
          );
          emit(
            RegisterSuccessState(AuthSuccessResponse.fromMap(response.data)),
          );
        })
        .catchError((error) {
          if (error.response != null) {
            emit(
              RegisterErrorState(
                AuthErrorResponse.fromMap(error.response.data),
              ),
            );
          } else {
            RegisterErrorState(
              AuthErrorResponse(),
              errorMessage: error.message,
            );
          }
        });
  }
}
