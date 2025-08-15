import 'package:beit_sakin/core/constants/app_colors.dart';
import 'package:beit_sakin/core/helpers/responsive.dart';
import 'package:flutter/material.dart';

class ToggleOption extends StatelessWidget {
  final bool isSelected;
  final String leftLabel;
  final String rightLabel;
  final VoidCallback onLeftTap;
  final VoidCallback onRightTap;

  const ToggleOption({
    super.key,
    required this.isSelected,
    required this.leftLabel,
    required this.rightLabel,
    required this.onLeftTap,
    required this.onRightTap,
  });

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Container(
      height: r.height(60),
      decoration: BoxDecoration(
        color: const Color(0xffF2F6FD),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Stack(
        children: [
          // Animated Background
          AnimatedAlign(
            alignment: isSelected
                ? Alignment.centerLeft
                : Alignment.centerRight,
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeInOut,
            child: Container(
              width: r.width(180),
              height: r.height(50),
              margin: EdgeInsets.symmetric(horizontal: r.width(2)),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: onLeftTap,
                  child: Center(
                    child: Text(
                      leftLabel,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected
                            ? AppColors.textPrimaryTwo
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: onRightTap,
                  child: Center(
                    child: Text(
                      rightLabel,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: !isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: !isSelected
                            ? AppColors.textPrimaryTwo
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
