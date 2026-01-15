import 'package:flutter/material.dart';
import 'app_field.dart';

class CustomPasswordField extends StatefulWidget {
  const CustomPasswordField({
    super.key,
    required this.hintText,
    this.controller,
    this.validator,
  });

  final String hintText;
  final TextEditingController? controller;

  final String? Function(String?)? validator;

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool isHidden = true;

  @override
  Widget build(BuildContext context) {
    return AppField(
      controller: widget.controller,
      validator: widget.validator,
      endIcon: IconButton(
        icon: Icon(isHidden ? Icons.visibility_off : Icons.visibility),
        onPressed: () {
          setState(() {
            isHidden = !isHidden;
          });
        },
      ),
      hintText: widget.hintText,
      obscureText: isHidden,
    );
  }
}