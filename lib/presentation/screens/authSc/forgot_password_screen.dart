import 'package:beit_sakin/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:beit_sakin/presentation/screens/authSc/widgets/auth_button.dart';
import 'package:beit_sakin/presentation/screens/authSc/widgets/auth_headar.dart';
import 'package:beit_sakin/presentation/screens/authSc/widgets/auth_text_field.dart';
import '../../../../core/helpers/responsive.dart';
import '../../../../core/constants/app_assets.dart';
import '../../../../core/constants/app_strings.dart';
import '../../blocs/auth/auth_bloc.dart';

// ------------------ ToggleOption Widget ------------------
class ToggleOption extends StatelessWidget {
  final bool isSelected;
  final String leftLabel;
  final String rightLabel;
  final VoidCallback onLeftTap;
  final VoidCallback onRightTap;

  const ToggleOption({
    super.key,
    required this.isSelected,
    required this.leftLabel,
    required this.rightLabel,
    required this.onLeftTap,
    required this.onRightTap,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Container(
      height: r.height(60),
      decoration: BoxDecoration(
        color: const Color(0xffF2F6FD),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          // Animated Background
          AnimatedAlign(
            alignment: isSelected
                ? Alignment.centerLeft
                : Alignment.centerRight,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: Container(
              width: r.width(180),
              height: r.height(50),
              margin: EdgeInsets.symmetric(horizontal: r.width(2)),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: onLeftTap,
                  child: Center(
                    child: Text(
                      leftLabel,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected
                            ? AppColors.textPrimaryTwo
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: onRightTap,
                  child: Center(
                    child: Text(
                      rightLabel,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: !isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: !isSelected
                            ? AppColors.textPrimaryTwo
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ------------------ ForgotPasswordScreen ------------------
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  bool _showEmailField = true;
  String _countryCode = '+20'; // رمز افتراضي لمصر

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
              SizedBox(height: r.height(20)),

              const AuthHeader(
                title: AppStrings.forgotPasswordTitle,
                subtitle: AppStrings.forgotPasswordSubtitle,
              ),
              SizedBox(height: r.height(40)),

              // Toggle Option
              ToggleOption(
                isSelected: _showEmailField,
                leftLabel: 'E-mail',
                rightLabel: 'Mobile Number',
                onLeftTap: () {
                  setState(() {
                    _showEmailField = true;
                  });
                },
                onRightTap: () {
                  setState(() {
                    _showEmailField = false;
                  });
                },
              ),
              SizedBox(height: r.height(24)),

              // Animated TextField
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) {
                  return FadeTransition(
                    opacity: animation,
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0.0, 0.2),
                        end: Offset.zero,
                      ).animate(animation),
                      child: child,
                    ),
                  );
                },
                child: _showEmailField
                    ? AuthTextField(
                        key: const ValueKey('emailField'),
                        controller: _emailController,
                        label: 'E-mail',
                        hintText: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        isPassword: false,
                        prefixIcon: SvgPicture.asset(AppAssets.emailIcon),
                        obscureText: true,
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Mobile Number',
                            style: TextStyle(fontSize: 14, color: Colors.grey),
                          ),
                          const SizedBox(height: 4),
                          IntlPhoneField(
                            controller: _phoneController,
                            decoration: InputDecoration(
                              contentPadding: EdgeInsets.symmetric(
                                vertical: r.height(16),
                                horizontal: r.width(12),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: Colors.grey[300]!,
                                ),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(
                                  color: Colors.grey[300]!,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(8),
                                borderSide: BorderSide(color: Colors.blue),
                              ),
                            ),
                            initialCountryCode: 'EG',
                            onCountryChanged: (country) {
                              _countryCode = '+${country.dialCode}';
                            },
                            keyboardType: TextInputType.phone,
                            validator: (value) {
                              if (value == null || value.number.isEmpty) {
                                return 'Please enter your phone number';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
              ),
              SizedBox(height: r.height(30)),

              // BlocConsumer لزر الإرسال
              BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state is AuthSuccess) {
                    Navigator.pushReplacementNamed(context, '/reset-password');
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
                        : 'Send code',
                    onPressed: () {
                      if (state is! AuthLoading) {
                        final contact = _showEmailField
                            ? _emailController.text.trim()
                            : '$_countryCode${_phoneController.text.trim()}';

                        context.read<AuthBloc>().add(
                          AuthForgotPasswordSubmitted(contact),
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
    );
  }
}
