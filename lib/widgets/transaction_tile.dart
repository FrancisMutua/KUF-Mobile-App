import 'package:flutter/material.dart';
import '../models/transaction_model.dart'; // Import the Transaction Model

const style = TextStyle(
  fontWeight: FontWeight.bold,
);

class TransactionTile extends StatelessWidget {
  const TransactionTile({
    required this.transaction,
    super.key,
  });

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListTile(
          dense: true,
          leading: Icon(
            transaction.amount < 0 ? Icons.arrow_downward : Icons.arrow_upward,
            color: transaction.amount > 0 ? Colors.green : Colors.red,
          ),
          title: Text(
            'KES.${transaction.amount.toStringAsFixed(2)}',
            style: style.copyWith(
              fontSize: 14,
              color: Theme.of(context).primaryColor,
            ),
          ),
          subtitle: Row(
            children: [
              Text(
                'Transaction type:: ${transaction.documentType}',
                style: style.copyWith(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey.shade800,
                ),
              ),
              const Spacer(),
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
