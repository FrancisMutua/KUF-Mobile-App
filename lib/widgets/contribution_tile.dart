import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // Import for date formatting
import 'package:kuf/models/contributions_model.dart';

const style = TextStyle(
  fontWeight: FontWeight.bold,
);

class ContributionTile extends StatelessWidget {
  const ContributionTile({
    required this.contribution,
    super.key,
  });

  final Contribution contribution;

  @override
  Widget build(BuildContext context) {
    // Format date to show only "dd/MM/yyyy"
    //String formattedDate = DateFormat('dd/MM/yyyy').format(contribution.dateOfPayment);

    return Column(
      children: [
        ListTile(
          dense: true,
          leading: Icon(
            contribution.status=='Pending' ? Icons.arrow_downward : Icons.arrow_upward,
            color: contribution.status=='Paid' ? Colors.green : Colors.red,
          ),
          title: Text(
            'KES. ${contribution.amount?.toStringAsFixed(2)}',
            style: style.copyWith(
              fontSize: 14,
              color: Theme.of(context).primaryColor,
            ),
          ),
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Status: ${contribution.status}',
                style: style.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: contribution.status=='Paid' ? Colors.green : Colors.red,
                ),
              ),
              Text(
                'Payment Date: ${contribution.paymentDate}',
                style: style.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
              Text(
                'Description: ${contribution.description}',
                style: style.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
            ],
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Divider(),
        ),
      ],
    );
  }
}
