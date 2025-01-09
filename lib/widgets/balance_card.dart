import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/constants.dart';

class BalanceCardWidget extends StatelessWidget {
  final TextEditingController phoneController;
  final TextEditingController amountController;
  final String label; // Changed from TextEditingController to String

  const BalanceCardWidget({
    super.key,
    required this.amountController,
    required this.phoneController,
    required this.label, // Expecting a String value for label
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: kprimaryGreen.withOpacity(0.6),
        ),
        borderRadius: BorderRadius.circular(8),
        color: Theme.of(context).cardColor,
        boxShadow: const [],
      ),
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  label, // Display the dynamic label here
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.poppins().fontFamily,
                  ),
                  textAlign: TextAlign.left,
                ),
              ),
            ],
          ),
          const SizedBox(width: 10), // Adds space between the label and value
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: RichText(
              text: TextSpan(
                text: 'KES. ',
                children: [
                  TextSpan(
                    text: '108000', // Placeholder balance value
                    style: const TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: 24,
                      color: ksecondaryOrange,
                    ),
                  ),
                ],
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 10,
                  color: ksecondaryOrange,
                  fontFamily: GoogleFonts.montserrat().fontFamily,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
