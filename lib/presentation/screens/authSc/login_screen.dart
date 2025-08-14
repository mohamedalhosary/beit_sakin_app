// lib/presentation/screens/auth/login_screen.dart

import 'package:beit_sakin/presentation/screens/authSc/widgets/auth_headar.dart';
import 'package:beit_sakin/presentation/screens/splashSc/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:beit_sakin/core/constants/app_colors.dart';
import 'package:beit_sakin/core/constants/app_strings.dart';
import 'package:beit_sakin/core/helpers/responsive.dart';
import 'package:beit_sakin/presentation/blocs/auth/auth_bloc.dart';

import 'widgets/auth_button.dart';
import 'widgets/auth_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: r.width(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: r.height(40)),

              // رأس الصفحة
              AuthHeader(
                titleTwo: AppStrings.loginTitle,
                title: AppStrings.signupTitle,
                subtitle: AppStrings.loginSubtitle,
                navigateTo: OnboardingScreen(),
              ),

              SizedBox(height: r.height(40)),

              AuthTextField(
                controller: _emailController,
                label: AppStrings.email,
                keyboardType: TextInputType.emailAddress,
                hintText: AppStrings.emailHint,
                isPassword: false,
                obscureText: false,
              ),
              // SizedBox(height: r.height(20)),

              // حقل كلمة المرور
              AuthTextField(
                controller: _passwordController,
                label: AppStrings.password,
                isPassword: true,
                hintText: AppStrings.passwordHint,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
              ),

              // زر نسيت كلمة المرور
              Align(
                alignment: Alignment.center,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/forgot-password');
                  },
                  child: const Text(
                    AppStrings.forgotPassword,
                    style: TextStyle(color: AppColors.primary),
                  ),
                ),
              ),
              SizedBox(height: r.height(20)),

              // زر تسجيل الدخول
              BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    Navigator.pushReplacementNamed(context, '/home');
                  } else if (state is AuthFailure) {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(state.error)));
                  }
                },
                builder: (context, state) {
                  return AuthButton(
                    text: state is AuthLoading
                        ? AppStrings.loading
                        : AppStrings.login,
                    onPressed: () {
                      if (state is! AuthLoading) {
                        context.read<AuthBloc>().add(
                          AuthLoginSubmitted(
                            email: _emailController.text.trim(),
                            password: _passwordController.text.trim(),
                          ),
                        );
                      }
                    },
                  );
                },
              ),

              SizedBox(height: r.height(30)),

              // نص انشاء حساب جديد
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(AppStrings.noAccount),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/signup');
                    },
                    child: const Text(
                      AppStrings.signup,
                      style: TextStyle(color: AppColors.primary),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
