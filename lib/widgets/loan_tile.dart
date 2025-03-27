import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:kuf/models/loan_model.dart';
import 'package:kuf/utils/constants.dart';

const style = TextStyle(
  fontWeight: FontWeight.bold,
);

class LoanTile extends StatelessWidget {
  const LoanTile({
    super.key,
    required this.loan,
  });

  final LoanModel loan;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          dense: true,
          leading: Icon( Icons.money_off_csred_rounded ,
            color : Colors.red,
          ),
          title: Text(
            'KES.${loan.amount?.toStringAsFixed(2)}',
            style: style.copyWith(
              fontSize: 14,
              color: Theme.of(context).primaryColor,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // First Row: Left-aligned and Right-aligned
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Submitted On: ${loan.dateOfApplication != null ? '' : 'N/A'}',

                    style: style.copyWith(
                      fontSize: 12,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  Text(
                    'Payment Period : ${loan.paymentPeriod }',

                    style: style.copyWith(
                      fontSize: 12
                      //color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
              kSBox5H,
              // Second Row: Left-aligned and Right-aligned
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(
                    'Status: ${loan.status}',
                    style: style.copyWith(
                      fontSize: 12,
                      color: ksecondaryOrange,
                    ),
                  ),
                  Text(
                    'Approved On: ${loan.dateOfApproval != null ? '' : 'N/A'}',
                    style: style.copyWith(
                      fontSize: 12,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Text(
                    'Stage: ${loan.approvalStage}',
                    style: style.copyWith(
                      fontSize: 12,
                      color: kprimaryGreen,
                    ),
                  ),
                  Text(
                    'Approved: ${loan.approverName}',
                    style: style.copyWith(
                      fontSize: 12,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 12),
          child: Divider(),
        ),
      ],
    );
  }
}
