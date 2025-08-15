import 'package:beit_sakin/core/constants/app_assets.dart';
import 'package:beit_sakin/core/constants/app_strings.dart';

class OnboardingData {
  final String image;
  final String title;
  final String subtitle;

  OnboardingData({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}

final onboardingItems = [
  OnboardingData(
    image: AppAssets.searchJob,
    title: AppStrings.onboardingSearchJob,
    subtitle: AppStrings.onboardingSearchJobSubtitle,
  ),
  OnboardingData(
    image: AppAssets.browseJobs,
    title: AppStrings.onboardingBrowseJobs,
    subtitle: AppStrings.onboardingBrowseJobsSubtitle,
  ),
  OnboardingData(
    image: AppAssets.applyJobs,
    title: AppStrings.onboardingApplyJobs,
    subtitle: AppStrings.onboardingApplyJobsSubtitle,
  ),
  OnboardingData(
    image: AppAssets.makeCareer,
    title: AppStrings.onboardingMakeCareer,
    subtitle: AppStrings.onboardingMakeCareerSubtitle,
  ),
  OnboardingData(
    image: AppAssets.searchDream,
    title: AppStrings.onboardingMakecareer,
    subtitle: AppStrings.onboardingSearchJobSubtitle,
  ),
  OnboardingData(
    image: AppAssets.makeDream,
    title: AppStrings.onboardingDone,
    subtitle: AppStrings.onboardingMakeCareerSubtitle,
  ),
];
