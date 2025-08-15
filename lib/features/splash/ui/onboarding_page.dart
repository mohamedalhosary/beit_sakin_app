import 'package:beit_sakin/features/splash/data/models/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/helpers/responsive.dart';

class OnboardingPage extends StatelessWidget {
  final OnboardingData data;
  const OnboardingPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Column(
      children: [
        ClipPath(
          clipper: BottomSemiCircleClipper(),
          child: Container(
            height: r.height(150),
            width: double.infinity,
            color: AppColors.primary.withOpacity(0.1),
          ),
        ),
        SizedBox(height: r.height(20)),
        SvgPicture.asset(
          data.image,
          height: r.height(300),
          fit: BoxFit.contain,
        ),
        Text(
          data.title,
          style: TextStyle(fontSize: r.font(22), fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: r.height(10)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: r.width(24)),
          child: Text(
            data.subtitle,
            style: TextStyle(
              fontSize: r.font(16),
              color: AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}

class BottomSemiCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 80);
    path.quadraticBezierTo(
      size.width / 2,
      size.height + 80,
      size.width,
      size.height - 80,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
