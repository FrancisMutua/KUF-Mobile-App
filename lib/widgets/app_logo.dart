import 'package:flutter/cupertino.dart';

/// Reusable Logo Widget
class AppLogo extends StatelessWidget {
  final double width;
  const AppLogo({super.key, required this.width});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/kuf_logo.png',
      width: width,
    );
  }
}