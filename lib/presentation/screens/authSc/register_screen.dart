// lib/presentation/screens/auth/signup_screen.dart

import 'package:beit_sakin/core/constants/app_assets.dart';
import 'package:beit_sakin/presentation/screens/authSc/login_screen.dart';
import 'package:beit_sakin/presentation/screens/authSc/widgets/auth_headar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:beit_sakin/core/constants/app_colors.dart';
import 'package:beit_sakin/core/constants/app_strings.dart';
import 'package:beit_sakin/core/helpers/responsive.dart';
import 'package:beit_sakin/presentation/blocs/auth/auth_bloc.dart';
import 'package:flutter_svg/svg.dart';

import 'widgets/auth_button.dart';
import 'widgets/auth_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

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
              AuthHeader(
                title: AppStrings.signupTitle,
                titleTwo: AppStrings.signupTitleTwo,
                subtitle: AppStrings.signupSubtitle,
                navigateTo: LoginScreen(),
              ),
              SizedBox(height: r.height(16)),

              AuthTextField(
                controller: _nameController,
                label: AppStrings.fullName,
                hintText: AppStrings.nameHint,
                keyboardType: TextInputType.name,
                isPassword: false,
                obscureText: false,
                prefixIcon: SvgPicture.asset(
                  AppAssets.personalIcon,
                  height: 7,
                  width: 7,
                ),
              ),

              //SizedBox(height: r.height()),
              AuthTextField(
                controller: _emailController,
                label: AppStrings.email,
                keyboardType: TextInputType.emailAddress,
                hintText: AppStrings.emailHint,
                isPassword: false,
                obscureText: false,
                prefixIcon: SvgPicture.asset(AppAssets.emailIcon),
              ),

              //SizedBox(height: r.height(20)),
              AuthTextField(
                controller: _passwordController,
                label: AppStrings.password,
                isPassword: true,
                hintText: AppStrings.passwordHint,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                prefixIcon: SvgPicture.asset(AppAssets.passwordIcon),
              ),
              AuthTextField(
                controller: _confirmPasswordController,
                label: AppStrings.confirmPassword,
                isPassword: true,
                hintText: AppStrings.confirmPasswordHint,
                keyboardType: TextInputType.visiblePassword,
                obscureText: true,
                prefixIcon: SvgPicture.asset(AppAssets.confirmPasswordIcon),
              ),

              SizedBox(height: r.height(20)),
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
                        : AppStrings.signup,
                    onPressed: () {
                      if (state is! AuthLoading) {
                        context.read<AuthBloc>().add(
                          AuthRegisterSubmitted(
                            name: _nameController.text.trim(),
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

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(AppStrings.haveAccount),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/login');
                    },
                    child: const Text(
                      AppStrings.login,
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
