import 'package:flutter/material.dart';

import '../utils/constants.dart';

class CustomElevatedBtnWidget extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final Color? backgrounColor;
  final Color? foregrounColor;
  final Widget? icon;

  const CustomElevatedBtnWidget({
    super.key,
    required this.label,
    required this.onPressed,
    this.backgrounColor,
    this.foregrounColor,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        foregroundColor: foregrounColor ?? Colors.white,
        backgroundColor: backgrounColor ?? kprimaryGreen,
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon ?? const SizedBox(),
          Text(label),
        ],
      ),
    );
  }
}
