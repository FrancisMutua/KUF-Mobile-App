import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../utils/constants.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final bool isVisible; // To control visibility
  final Widget Function(BuildContext) bottomSheetContent; // Bottom sheet content builder

  const CustomFloatingActionButton({
    Key? key,
    required this.isVisible,
    required this.bottomSheetContent,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox(); // Hide FAB if not visible

    return FloatingActionButton(
      foregroundColor: Colors.white,
      backgroundColor: kprimaryGreen,
      onPressed: () {
        showModalBottomSheet(
          backgroundColor: Colors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
          ),
          context: context,
          builder: (context) => bottomSheetContent(context),
        );
      },
      child: const Icon(Icons.add),
    );
  }
}
