import 'package:beit_sakin/core/constants/app_assets.dart';
import 'package:beit_sakin/core/constants/app_colors.dart';
import 'package:beit_sakin/core/func/navigate_after_splash.dart';
import 'package:beit_sakin/core/helpers/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    NavigateAfterSplash.navigate(context);
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.textPrimary, AppColors.splashSecondary],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: SvgPicture.asset(
          AppAssets.logoApp,
          width: r.width(200),
          height: r.height(200),
        ),
      ),
    );
  }
}
