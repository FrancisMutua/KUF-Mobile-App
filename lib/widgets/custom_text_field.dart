import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../utils/constants.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;
  final String? Function(String?)? validator;
  final bool? readOnly;
  final TextInputType? kType;
  final VoidCallback? onPressed;
  final Function(String)? onFieldSubmitted;
  final Function(String)? onChanged; // Made optional
  final Widget? suffixIcon;
  final List<TextInputFormatter>? inputFormatters;

  const AppTextField({
    super.key,
    this.controller,
    this.hintText,
    this.labelText,
    this.validator,
    this.readOnly,
    this.onPressed,
    this.suffixIcon,
    this.kType,
    this.inputFormatters,
    this.onFieldSubmitted,
    this.onChanged, // Now optional
  });

  @override
  Widget build(BuildContext context) {
    final border = UnderlineInputBorder(
      borderSide: BorderSide(color: Theme.of(context).dividerColor, width: 0.5),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 30.0),
      child: TextFormField(
        onFieldSubmitted: onFieldSubmitted,
        onChanged: onChanged, // Now supported but optional
        inputFormatters: inputFormatters,
        onTap: onPressed,
        readOnly: readOnly ?? false,
        controller: controller,
        keyboardType: kType,
        decoration: InputDecoration(
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: const BorderSide(color: kprimaryGreen),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 15),
          suffixIcon: suffixIcon,
          label: labelText != null ? Text(labelText!) : null,
          labelStyle: const TextStyle(fontWeight: FontWeight.w400),
          hintText: hintText,
        ),
        validator: validator,
      ),
    );
  }
}
