import 'package:beit_sakin/presentation/screens/authSc/forgot_password_screen.dart';
import 'package:beit_sakin/presentation/screens/authSc/login_screen.dart';
import 'package:beit_sakin/presentation/screens/authSc/register_screen.dart';
import 'package:beit_sakin/presentation/screens/authSc/rest_password.dart';
import 'package:beit_sakin/presentation/screens/home/home_screen.dart';
import 'package:beit_sakin/presentation/screens/splashSc/onboarding_screen.dart';
import 'package:beit_sakin/presentation/screens/splashSc/splash.dart';
import 'package:flutter/material.dart';
import '../../../core/constants/app_routes.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case AppRoutes.onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());

      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case AppRoutes.signup:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());

      case AppRoutes.forgotPassword:
        return MaterialPageRoute(builder: (_) => ForgotPasswordScreen());

      case AppRoutes.resetPassword:
        return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      default:
        return MaterialPageRoute(builder: (_) => const Scaffold());
    }
  }
}
