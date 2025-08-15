import 'package:beit_sakin/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:beit_sakin/core/helpers/responsive.dart';

class AppActionButtons extends StatelessWidget {
  final String leftText;
  final String rightText;
  final VoidCallback onLeftPressed;
  final VoidCallback onRightPressed;
  final Color rightButtonColor;
  final Color rightTextColor;
  final double? rightButtonWidth;

  const AppActionButtons({
    super.key,
    required this.leftText,
    required this.rightText,
    required this.onLeftPressed,
    required this.onRightPressed,
    this.rightButtonColor = AppColors.buttonColor,
    this.rightTextColor = Colors.white,
    this.rightButtonWidth,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: r.width(30),
        vertical: r.height(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          TextButton(onPressed: onLeftPressed, child: Text(leftText)),
          SizedBox(
            width: rightButtonWidth ?? r.width(120),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: rightButtonColor,
                padding: EdgeInsets.symmetric(vertical: r.height(12)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(r.width(8)),
                ),
              ),
              onPressed: onRightPressed,
              child: Text(rightText, style: TextStyle(color: rightTextColor)),
            ),
          ),
        ],
      ),
    );
  }
}
