import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../utils/constants.dart';

class BalanceCardWidget extends StatelessWidget {
  final TextEditingController phoneController;
  final TextEditingController amountController;
  final String label;
  final double amount;
  const BalanceCardWidget({
    super.key,
    required this.amountController,
    required this.phoneController,
    required this.label,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: kprimaryGreen.withOpacity(0.6),
        ),
        borderRadius: BorderRadius.circular(16),
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: kprimaryGreen.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // Dynamically calculate font size based on the card height
          double fontSize = constraints.maxHeight * 0.14; // 20% of card height

          // You can also adjust font weight or size based on width if desired
          if (constraints.maxWidth > 400) {
            fontSize = fontSize + 4; // Increase size for wider cards
          }

          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: GoogleFonts.poppins().fontFamily,
                    fontSize: fontSize, // Dynamic font size
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              kSBox10H, // Adds space between the label and value
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: RichText(
                  text: TextSpan(
                    text: 'KES. ',
                    children: [
                      TextSpan(
                        text: '$amount', // Placeholder balance value
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: fontSize * 1.6, // Adjust based on font size
                          color: ksecondaryOrange,
                        ),
                      ),
                    ],
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      fontSize: fontSize * 0.5, // Adjust based on font size
                      color: ksecondaryOrange,
                      fontFamily: GoogleFonts.montserrat().fontFamily,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
