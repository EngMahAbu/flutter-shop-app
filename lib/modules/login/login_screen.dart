import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/home_page.dart';
import 'package:shop_app/modules/login/cubit/login_cubit.dart';
import 'package:shop_app/modules/register/register_screen.dart';
import 'package:shop_app/shared/components/components.dart';
import 'package:shop_app/shared/components/constants.dart';
import 'package:shop_app/shared/network/local/shared_preferences_helper.dart';
import 'cubit/login_states.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController emailFieldController = TextEditingController();
    TextEditingController passwordFieldController = TextEditingController();
    GlobalKey<FormState> formKey = GlobalKey();

    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {
          if (state is LoginSuccessState) {
            // Save User Data for later retrieval, API doesn't provide
            // a mechanism to get user data
            SharedPreferencesHelper.setData(USER_DATA_LIST_KEY, [
                  state.response.user.name,
                  emailFieldController.text,
                  'unavailable',
                ])
                .then((value) {
                  showToast(
                    message: 'Welcome ${state.response.user.name}!',
                    backgroundColor: Colors.green,
                  );
                  navigateToAndRemove(context, HomePage());
                })
                .catchError((error) {
                  throw 'error occurred while saving user data: ${error.toString()}';
                });
          } else if (state is LoginErrorState) {
            showToast(
              message: state.errorMessage ?? state.response.message,
              backgroundColor: Colors.red,
            );
          }
        },

        builder: (context, state) {
          LoginCubit cubit = LoginCubit.get(context);

          return Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(25),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Login now to see our exclusive offers!',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    formField(
                      label: 'Email Address',
                      prefixIcon: Icons.email_outlined,
                      validator: (value) {
                        return (value == null || value.isEmpty)
                            ? 'an email is required'
                            : null;
                      },
                      inputType: TextInputType.emailAddress,
                      controller: emailFieldController,
                    ),
                    SizedBox(height: 20),
                    formField(
                      label: 'Password',
                      prefixIcon: Icons.lock_outline,
                      suffixIcon: Icons.visibility_outlined,
                      validator: (value) {
                        return (value == null || value.isEmpty)
                            ? 'a password is required too!'
                            : null;
                      },
                      inputType: TextInputType.visiblePassword,
                      hidePassword: cubit.hidePassword,
                      onSuffixIconTapped: () {
                        cubit.togglePassword();
                      },
                      onSubmit: (value) {
                        if (formKey.currentState != null &&
                            !formKey.currentState!.validate()) {
                          return;
                        }
                        cubit.loginUser(
                          emailFieldController.text,
                          passwordFieldController.text,
                        );
                      },
                      controller: passwordFieldController,
                    ),
                    SizedBox(height: 20),
                    ConditionalBuilder(
                      condition: state is LoginLoadingState,
                      builder: (context) =>
                          Center(child: CircularProgressIndicator()),
                      fallback: (context) => Container(
                        width: double.infinity,
                        decoration: BoxDecoration(color: Colors.deepOrange),
                        child: TextButton(
                          onPressed: () {
                            if (formKey.currentState != null &&
                                !formKey.currentState!.validate()) {
                              return;
                            }
                            cubit.loginUser(
                              emailFieldController.text,
                              passwordFieldController.text,
                            );
                          },
                          child: Text(
                            'Login',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Don\'t have an account?'),
                        TextButton(
                          onPressed: () {
                            navigateTo(context, RegisterScreen());
                          },
                          child: Text(
                            'Register',
                            style: TextStyle(color: Colors.deepOrange),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
