import 'package:flutter/material.dart';

class DropDownAppTextField extends StatelessWidget {
  final String? labelText;
  final String? hintText;
  final String? Function(String?)? validator;
  final List<DropdownMenuItem<String>> items;
  final String? selectedValue;
  final ValueChanged<String?>? onChanged;

  const DropDownAppTextField({
    super.key,
    this.labelText,
    this.hintText,
    this.validator,
    required this.items,
    this.selectedValue,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final border = UnderlineInputBorder(
      borderSide: BorderSide(color: Theme.of(context).dividerColor, width: 0.5),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 30.0),
      child: DropdownButtonFormField<String>(
        value: selectedValue,
        onChanged: onChanged,
        decoration: InputDecoration(
          enabledBorder: border,
          focusedBorder: border.copyWith(
            borderSide: const BorderSide(color: Colors.green),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 15),
          label: labelText != null ? Text(labelText!) : null,
          labelStyle: const TextStyle(fontWeight: FontWeight.w400),
          hintText: hintText,
        ),
        validator: validator,
        items: items, // Now directly accepts DropdownMenuItem<String>
      ),
    );
  }
}
