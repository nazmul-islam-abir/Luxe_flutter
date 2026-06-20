import 'package:get/get.dart';
import 'package:luxe/screens/forgot_password.dart';
import 'package:luxe/screens/terms&condition.dart';

import '../screens/home_screen.dart';
import '../screens/login_screen.dart';
import '../screens/registration_screen.dart';
import '../screens/splash_screen.dart';
import '../screens/verification_link.dart';
import '../screens/wrapper_screen.dart';

class AppRoute {
  static String Login_screen = "/login_screen";
  static String Home_screen = "/home_screen";
  static String Splash_screen = "/splash_screen";
  static String FORGOT_PASS_SCREEN = "/forgot_pass_screen";
  static String REGISTRATION_SCREEN = "/registration_screen";
  static String TERMS_CONDITION = "/terms_condition";
  static String VERIFICATIONLINK_SCREEN = "/verification_link";
  static String WRAPPER_SCREEN = "/wrapper_screen";
  static List<GetPage> page_route = [
    GetPage(
      name: Login_screen,
      page: () => login_screen(),
      transitionDuration: Duration(microseconds: 6000),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: Home_screen,
      page: () => home_screen(),
      transitionDuration: Duration(microseconds: 6000),
      transition: Transition.leftToRight,
    ),
    GetPage(
      name: Splash_screen,
      page: () => SplashScreen(),
      transitionDuration: Duration(microseconds: 6000),
      transition: Transition.cupertino,
    ),

    GetPage(
      name: REGISTRATION_SCREEN,
      page: () => registration_screen(),
      transitionDuration: Duration(microseconds: 6000),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: FORGOT_PASS_SCREEN,
      page: () => forgot_pass_screen(),
      transitionDuration: Duration(microseconds: 6000),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: TERMS_CONDITION,
      page: () => terms_condition(),
      transitionDuration: Duration(microseconds: 6000),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: VERIFICATIONLINK_SCREEN,
      page: () => verification_link(),
      transitionDuration: Duration(microseconds: 6000),
      transition: Transition.cupertino,
    ),
    GetPage(
      name: WRAPPER_SCREEN,
      page: () => WrapperScreen(),
      transitionDuration: Duration(microseconds: 6000),
      transition: Transition.cupertino,
    ),
  ];
}
