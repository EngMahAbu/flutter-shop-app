import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_app/layout/home_page.dart';
import 'package:shop_app/modules/login/login_screen.dart';
import 'package:shop_app/shared/components/constants.dart';
import 'package:shop_app/shared/my_bloc_observer.dart';
import 'package:shop_app/shared/network/local/shared_preferences_helper.dart';
import 'package:shop_app/shared/styles/themes.dart';
import 'modules/on_boarding/on_boarding_screen.dart';

void main() async {
  WidgetsFlutterBinding();
  Bloc.observer = MyBlocObserver();
  bool? isOnboardingShown = await SharedPreferencesHelper.getBool(
    IS_ONBOARDING_SHOWN_KEY,
  );
  String? userToken = await SharedPreferencesHelper.getString(USER_TOKEN_KEY);
  runApp(MyApp(isOnboardingShown: isOnboardingShown, userToken: userToken));
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
    required this.isOnboardingShown,
    required this.userToken,
  });

  final bool? isOnboardingShown;
  final String? userToken;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      home: launcherScreen(),
    );
  }

  Widget launcherScreen() {
    if (isOnboardingShown == null) {
      return OnBoardingScreen();
    } else {
      if (userToken == null) {
        return LoginScreen();
      } else {
        return HomePage();
      }
    }
  }
}
