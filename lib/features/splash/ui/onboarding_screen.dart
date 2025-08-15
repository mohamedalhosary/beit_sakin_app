import 'package:beit_sakin/features/splash/data/models/onboarding_model.dart';
import 'package:beit_sakin/features/splash/logic/cubit/onboarding_cubit.dart';
import 'package:beit_sakin/features/splash/logic/cubit/onboarding_state.dart';
import 'package:beit_sakin/features/splash/ui/onboarding_page.dart';
import 'package:beit_sakin/features/splash/ui/widgets/onboarding_indicator.dart';
import 'package:beit_sakin/features/widgets/primary_button_row.dart';
import 'package:beit_sakin/core/func/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/helpers/responsive.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final pageController = PageController();
    final r = Responsive(context);

    return BlocBuilder<OnboardingCubit, OnboardingState>(
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: pageController,
                    onPageChanged: (index) {
                      context.read<OnboardingCubit>().changePage(index);
                    },
                    itemCount: onboardingItems.length,
                    itemBuilder: (_, index) =>
                        OnboardingPage(data: onboardingItems[index]),
                  ),
                ),

                OnboardingIndicator(
                  itemCount: onboardingItems.length,
                  currentPage: state.currentPage,
                ),
                SizedBox(height: r.height(16)),
                AppActionButtons(
                  leftText: AppStrings.skip,
                  rightText: state.currentPage == onboardingItems.length - 1
                      ? AppStrings.explore
                      : AppStrings.next,
                  rightButtonColor: AppColors.buttonColor,
                  rightTextColor: AppColors.buttonText,
                  onLeftPressed: () {
                    pageController.jumpToPage(onboardingItems.length - 1);
                    context.read<OnboardingCubit>().skip(
                      onboardingItems.length,
                    );
                    NavigationService.completeOnboarding(context);
                  },
                  onRightPressed: () {
                    if (state?.currentPage == onboardingItems.length - 1) {
                      NavigationService.completeOnboarding(context);
                    } else {
                      context.read<OnboardingCubit>().nextPage(
                        onboardingItems.length,
                      );
                      pageController.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    }
                  },
                ),

                SizedBox(height: r.height(20)),
              ],
            ),
          ),
        );
      },
    );
  }
}
