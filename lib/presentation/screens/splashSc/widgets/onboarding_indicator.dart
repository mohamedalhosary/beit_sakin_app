import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/helpers/responsive.dart';

class OnboardingIndicator extends StatelessWidget {
  final int itemCount;
  final int currentPage;

  const OnboardingIndicator({
    super.key,
    required this.itemCount,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        itemCount,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          margin: EdgeInsets.symmetric(horizontal: r.width(4)),
          height: r.height(8),
          width: currentPage == index ? r.width(27) : r.width(12),
          decoration: BoxDecoration(
            color: currentPage == index
                ? AppColors.primary
                : AppColors.primary.withOpacity(0.2),
            borderRadius: BorderRadius.circular(r.width(4)),
          ),
        ),
      ),
    );
  }
}
