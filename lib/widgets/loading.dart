import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/constants.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key, this.information});

  final dynamic information;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(
          height: 50,
        ),
        const Center(
          child: CupertinoActivityIndicator(
            color: ksecondaryOrange,
            radius: 20,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        if (information != null)
          Padding(
            padding: const EdgeInsets.all(8),
            child: Text(
              information.toString(),
              style: TextStyle(
                color: kprimaryGreen,
                fontWeight: FontWeight.normal,
                fontFamily: GoogleFonts.chivo().fontFamily,
              ),
            ),
          ),
        const SizedBox(
          height: 10,
        ),
      ],
    );
  }
}
