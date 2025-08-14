// lib/presentation/screens/auth/widgets/auth_header.dart

import 'package:beit_sakin/presentation/screens/splashSc/onboarding_screen.dart';
import 'package:flutter/material.dart';
import 'package:beit_sakin/core/helpers/responsive.dart';
import 'package:beit_sakin/core/constants/app_colors.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String? titleTwo;
  final String subtitle;
  final Widget? navigateTo;

  const AuthHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.navigateTo,
    this.titleTwo,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            if (navigateTo != null) {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => navigateTo!),
              );
            } else {
              Navigator.pop(context);
            }
          },
        ),

        SizedBox(height: r.height(14)),
        Text(
          title,
          style: TextStyle(
            fontSize: r.font(24),
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: r.height(8)),
        Text(
          titleTwo ?? '',
          style: TextStyle(
            fontSize: r.font(25),
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimaryTwo,
          ),
        ),
        SizedBox(height: r.height(8)),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: r.font(16),
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
