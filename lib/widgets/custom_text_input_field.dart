import 'package:flutter/material.dart';

/// A reusable custom text field widget with validation support
class CustomTextField extends StatelessWidget {
  final String labelText;
  final bool isPassword;
  final Icon prefixIcon;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.labelText,
    this.isPassword = false,
    required this.prefixIcon,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isPassword?isPassword:false,
      controller: controller,
      keyboardType: keyboardType,
      validator: validator, // Using the validator function here
      decoration: InputDecoration(
        labelText: labelText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        prefixIcon: prefixIcon,
      ),
    );
  }
}
