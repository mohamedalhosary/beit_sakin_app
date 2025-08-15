import 'package:beit_sakin/features/auth/logic/cubit/auth_cubit.dart';
import 'package:beit_sakin/features/auth/ui/widgets/auth_header.dart';
import 'package:beit_sakin/features/auth/ui/widgets/auth_text_filed.dart';
import 'package:beit_sakin/features/splash/ui/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:beit_sakin/core/constants/app_colors.dart';
import 'package:beit_sakin/core/constants/app_strings.dart';
import 'package:beit_sakin/core/helpers/responsive.dart';

import 'widgets/auth_button.dart';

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

              AuthTextField(
                controller: _passwordController,
                label: AppStrings.password,
                isPassword: true,
                hintText: AppStrings.passwordHint,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
              ),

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

              // زر تسجيل الدخول باستخدام Cubit
              BlocConsumer<AuthCubit, AuthState>(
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
                        context.read<AuthCubit>().login(
                          email: _emailController.text.trim(),
                          password: _passwordController.text.trim(),
                        );
                      }
                    },
                  );
                },
              ),

              SizedBox(height: r.height(30)),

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
