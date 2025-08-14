import 'package:flutter/material.dart';

/// Responsive helper class to make the app adaptive
/// across mobile, tablet, and desktop.
class Responsive {
  final BuildContext context;
  final double _screenWidth;
  final double _screenHeight;

  Responsive(this.context)
    : _screenWidth = MediaQuery.of(context).size.width,
      _screenHeight = MediaQuery.of(context).size.height;

  /// Width scaling based on reference width (375 for mobile design)
  double width(double value) => _screenWidth * (value / 375);

  /// Height scaling based on reference height (812 for mobile design)
  double height(double value) => _screenHeight * (value / 812);

  /// Font size scaling (usually based on width)
  double font(double value) => width(value);

  /// Padding scaling
  EdgeInsets paddingAll(double value) => EdgeInsets.all(width(value));

  EdgeInsets paddingSymmetric({double horizontal = 0, double vertical = 0}) =>
      EdgeInsets.symmetric(
        horizontal: width(horizontal),
        vertical: height(vertical),
      );

  /// Spacing widgets
  SizedBox spaceH(double value) => SizedBox(height: height(value));
  SizedBox spaceW(double value) => SizedBox(width: width(value));

  /// Check if device is tablet or desktop
  bool get isTablet => _screenWidth >= 600 && _screenWidth < 1024;
  bool get isDesktop => _screenWidth >= 1024;
  bool get isMobile => _screenWidth < 600;

  static of(BuildContext context) {}
}
