import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/modules/login/cubit/login_cubit.dart';
import 'package:shop_app/shared/components/components.dart';

import 'cubit/login_states.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // LoginCubit cubit = LoginCubit.get(context);
    TextEditingController emailFieldController = TextEditingController();
    TextEditingController passwordFieldController = TextEditingController();

    return BlocProvider(
      create: (context) => LoginCubit(),
      child: BlocConsumer<LoginCubit, LoginStates>(
        listener: (context, state) {},
        builder: (context, state) => Scaffold(
          appBar: AppBar(),
          body: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Login',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                Text(
                  'Login now to see our exclusive offers!',
                  style: Theme.of(context).textTheme.titleMedium,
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
                  isPassword: true,
                  onSuffixIconTapped: () {},
                  onSubmit: (value) {},
                  controller: passwordFieldController,
                ),
                SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(color: Colors.blue),
                  child: TextButton(
                    onPressed: () {},
                    child: Text('Login', style: TextStyle(color: Colors.white)),
                  ),
                ),
                SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Don\'t have an account?'),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'Register',
                        style: TextStyle(color: Colors.blue),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
