import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/home_page.dart';
import 'package:shop_app/shared/components/components.dart';
import 'package:shop_app/shared/components/constants.dart';
import 'package:shop_app/shared/network/local/shared_preferences_helper.dart';
import 'cubit/register_cubit.dart';
import 'cubit/register_states.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameFieldController = TextEditingController();
    TextEditingController emailFieldController = TextEditingController();
    TextEditingController passwordFieldController = TextEditingController();
    TextEditingController passwordConfirmationFieldController =
        TextEditingController();
    TextEditingController phoneFieldController = TextEditingController();
    GlobalKey<FormState> formKey = GlobalKey();

    return BlocProvider(
      create: (context) => RegisterCubit(),
      child: BlocConsumer<RegisterCubit, RegisterStates>(
        listener: (context, state) {
          if (state is RegisterSuccessState) {
            // Save User Data for later retrieval, API doesn't provide
            // a mechanism to get user data
            SharedPreferencesHelper.setData(USER_DATA_LIST_KEY, [
                  nameFieldController.text,
                  emailFieldController.text,
                  phoneFieldController.text,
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
          } else if (state is RegisterErrorState) {
            showToast(
              message: state.errorMessage ?? state.response.message,
              backgroundColor: Colors.red,
            );
          }
        },

        builder: (context, state) {
          RegisterCubit cubit = RegisterCubit.get(context);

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
                      'Register',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Register now to see our exclusive offers!',
                      style: TextStyle(color: Colors.grey, fontSize: 16),
                    ),
                    SizedBox(height: 20),
                    formField(
                      label: 'Profile Name',
                      prefixIcon: Icons.person_outline,
                      validator: (value) {
                        return (value == null || value.isEmpty)
                            ? 'a profile name is required'
                            : null;
                      },
                      inputType: TextInputType.name,
                      controller: nameFieldController,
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
                      controller: passwordFieldController,
                    ),
                    SizedBox(height: 20),
                    formField(
                      label: 'Password Confirmation',
                      prefixIcon: Icons.lock_outline,
                      suffixIcon: Icons.visibility_outlined,
                      validator: (value) {
                        return (value == null || value.isEmpty)
                            ? 'it\'s better to confirm your password'
                            : null;
                      },
                      inputType: TextInputType.visiblePassword,
                      hidePassword: cubit.hidePasswordConfirmation,
                      onSuffixIconTapped: () {
                        cubit.togglePasswordConfirmation();
                      },
                      controller: passwordConfirmationFieldController,
                    ),
                    SizedBox(height: 20),
                    formField(
                      label: 'Phone',
                      prefixIcon: Icons.phone,
                      validator: (value) {
                        return (value == null || value.isEmpty)
                            ? 'a phone is required'
                            : null;
                      },
                      inputType: TextInputType.phone,
                      controller: phoneFieldController,
                    ),
                    SizedBox(height: 20),
                    ConditionalBuilder(
                      condition: state is RegisterLoadingState,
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
                            cubit.registerUser(
                              nameFieldController.text,
                              emailFieldController.text,
                              passwordFieldController.text,
                              passwordConfirmationFieldController.text,
                              phoneFieldController.text,
                            );
                          },
                          child: Text(
                            'Register',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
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
