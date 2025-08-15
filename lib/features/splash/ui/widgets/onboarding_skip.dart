import 'package:beit_sakin/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

class OnboardingSkip extends StatelessWidget {
  final VoidCallback onSkip;
  const OnboardingSkip({super.key, required this.onSkip});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: onSkip,
        child: const Text(AppStrings.onboardingSkip),
      ),
    );
  }
}
