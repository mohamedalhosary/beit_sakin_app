import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../core/helpers/responsive.dart';
import '../../../../core/constants/app_colors.dart';

class AuthTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final String label;
  final TextInputType keyboardType;
  final bool isPassword;
  final Widget? prefixIcon;

  const AuthTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.label,
    required this.keyboardType,
    this.isPassword = false,
    this.prefixIcon,
    required bool obscureText,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isPassword;
  }

  @override
  Widget build(BuildContext context) {
    final r = Responsive(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: r.height(8)),
      child: TextField(
        controller: widget.controller,
        keyboardType: widget.keyboardType,
        obscureText: _obscureText,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.all(r.width(14)),
          hintText: widget.hintText,
          labelText: widget.label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(r.width(12)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(r.width(12)),
            borderSide: BorderSide(color: AppColors.buttonColor),
          ),
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.isPassword
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: AppColors.textSecondary,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }
}
