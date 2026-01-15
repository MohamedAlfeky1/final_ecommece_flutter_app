import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppField extends StatelessWidget {
  const AppField({
    super.key,
    required this.hintText,
    this.obscureText = false,
    this.endIcon,
    this.controller,
    this.validator,
  });

  final String hintText;
  final bool obscureText;
  final Widget? endIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: obscureText,
      validator: validator,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.transparent,

        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Color(0xffE6E6E6)),
          borderRadius: BorderRadius.circular(10),
        ),

        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            color: AppColor.secondary,
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(10),
        ),

        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(10),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: Colors.red, width: 1.5),
          borderRadius: BorderRadius.circular(10),
        ),

        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        suffixIcon: endIcon,
      ),
      style: const TextStyle(color: Colors.black),
      cursorColor: AppColor.secondary,
    );
  }
}