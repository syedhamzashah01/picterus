import 'package:get/get.dart';
import 'package:picterus/view/auth/authLanding_screen.dart';
import 'package:picterus/view/home/checkList_screen.dart' show ChecklistScreen, CheckListScreen;
import 'package:picterus/view/onboarding/onboardin_screen.dart';

import '../view/auth/login_screen.dart';
import '../view/auth/signup_screen.dart';
import '../view/home/checkList_screen.dart' show ChecklistScreen;
import '../view/splash/splash_screen.dart' show SplashScreen;


class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String lading = '/lading';
  static const String check = '/check';
  static const String onboarding = '/onboarding';



  static List<GetPage> routes = [
    GetPage(
      name: splash,
      page: () => SplashScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: login,
      page: () => LoginScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: signup,
      page: () => SignupScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: lading,
      page: () => AuthLandingScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: check,
      page: () => ChecklistScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: onboarding,
      page: () =>OnboardingScreen(),
      transition: Transition.fadeIn,
    ),
  ];
}
