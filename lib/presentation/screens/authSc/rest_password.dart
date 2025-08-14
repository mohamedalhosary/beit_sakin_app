import 'package:beit_sakin/presentation/screens/authSc/widgets/auth_button.dart';
import 'package:beit_sakin/presentation/screens/authSc/widgets/auth_headar.dart';
import 'package:beit_sakin/presentation/screens/authSc/widgets/auth_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/helpers/responsive.dart';
import '../../blocs/auth/auth_bloc.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(r.width(16)),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AuthHeader(
                  title: AppStrings.resetPasswordTitle,
                  subtitle: AppStrings.resetPasswordSubtitle,
                ),
                SizedBox(height: r.height(30)),

                AuthTextField(
                  controller: _passwordController,
                  hintText: AppStrings.passwordHint,
                  obscureText: true,
                  keyboardType: TextInputType.visiblePassword,
                  label: AppStrings.password,
                  isPassword: false,
                ),
                SizedBox(height: r.height(16)),

                AuthTextField(
                  controller: _confirmPasswordController,
                  hintText: AppStrings.confirmPassword,
                  obscureText: true,
                  keyboardType: TextInputType.visiblePassword,
                  label: AppStrings.confirmPassword,
                  isPassword: false,
                ),
                SizedBox(height: r.height(24)),

                BlocBuilder<AuthBloc, AuthState>(
                  builder: (context, state) {
                    return AuthButton(
                      text: state is AuthLoading
                          ? AppStrings.loading
                          : AppStrings.resetPassword,
                      onPressed: () {
                        if (state is! AuthLoading) {
                          if (_passwordController.text.trim() !=
                              _confirmPasswordController.text.trim()) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(AppStrings.passwordsNotMatch),
                              ),
                            );
                            return;
                          }

                          context.read<AuthBloc>().add(
                            AuthResetPasswordSubmitted(
                              _passwordController.text.trim(),
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
