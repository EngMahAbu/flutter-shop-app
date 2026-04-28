import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/cubit/home_page_cubit.dart';
import 'package:shop_app/layout/cubit/home_page_states.dart';
import 'package:shop_app/modules/login/login_screen.dart';
import 'package:shop_app/shared/components/components.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController nameFieldController = TextEditingController();
    TextEditingController emailFieldController = TextEditingController();
    TextEditingController phoneFieldController = TextEditingController();
    GlobalKey<FormState> formKey = GlobalKey();
    HomePageCubit cubit = HomePageCubit.get(context)..getProfileInfo();

    return BlocConsumer<HomePageCubit, HomePageStates>(
      listener: (context, state) {
        if (state is ProfileGetSuccessState) {
          nameFieldController.text = state.userData[0];
          emailFieldController.text = state.userData[1];
          phoneFieldController.text = state.userData[2];
        } else if (state is ProfileUpdateErrorState) {
          showToast(message: 'Error Occurred!', backgroundColor: Colors.red);
        } else if (state is ProfileLogoutSuccessState) {
          navigateToAndRemove(context, LoginScreen());
        }
      },

      builder: (context, state) {
        return ConditionalBuilder(
          condition: state is ProfileGetLoadingState,
          builder: (context) => Center(child: CircularProgressIndicator()),
          fallback: (context) => Padding(
            padding: const EdgeInsets.all(25),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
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
                    condition: state is ProfileUpdateLoadingState,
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
                          cubit.updateProfileInfo(
                            nameFieldController.text,
                            emailFieldController.text,
                            phoneFieldController.text,
                          );
                        },
                        child: Text(
                          'Update',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  ConditionalBuilder(
                    condition: state is ProfileLogoutLoadingState,
                    builder: (context) =>
                        Center(child: CircularProgressIndicator()),
                    fallback: (context) => Container(
                      width: double.infinity,
                      decoration: BoxDecoration(color: Colors.deepOrange),
                      child: TextButton(
                        onPressed: () {
                          cubit.logout();
                        },
                        child: Text(
                          'Logout',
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
    );
  }
}
