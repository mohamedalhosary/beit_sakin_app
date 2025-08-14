import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../core/helpers/responsive.dart';

class BaseScreen extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;
  final EdgeInsets? padding;
  final Color? backgroundColor;

  const BaseScreen({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
    this.padding,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final responsive = Responsive(context);

    return Scaffold(
      backgroundColor: backgroundColor ?? Colors.white,
      body: SafeArea(
        child: Padding(
          padding: padding ?? responsive.paddingAll(16),
          child: Builder(
            builder: (_) {
              if (responsive.isDesktop && desktop != null) {
                return desktop!;
              } else if (responsive.isTablet && tablet != null) {
                return tablet!;
              } else {
                return mobile;
              }
            },
          ),
        ),
      ),
    );
  }
}

class ResponsiveHelper {
  static bool isMobilePhone() {
    if (!kIsWeb) {
      return true;
    } else {
      return false;
    }
  }

  static bool isWeb() {
    return kIsWeb;
  }

  static bool isMobile(context) {
    final size = MediaQuery.of(context).size.width;
    if (size < 650 || !kIsWeb) {
      return true;
    } else {
      return false;
    }
  }

  static bool isTab(context) {
    final size = MediaQuery.of(context).size.width;
    if (size < 1300 && size >= 650) {
      return true;
    } else {
      return false;
    }
  }

  static bool isDesktop(context) {
    final size = MediaQuery.of(context).size.width;
    if (size >= 1300) {
      return true;
    } else {
      return false;
    }
  }

  static double mediaWidth(context) {
    return MediaQuery.sizeOf(context).width;
  }

  static double mediaHeight(context) {
    return MediaQuery.sizeOf(context).width;
  }
}
