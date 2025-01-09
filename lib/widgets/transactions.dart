import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kuf/widgets/transaction_tile.dart';

import '../models/transaction_model.dart';
import '../services/transactions_service.dart';
import '../utils/constants.dart';
import 'approvals.dart';
import 'balance_card.dart';
import 'loading.dart';

class TransactionsWidget extends StatefulWidget {
  const TransactionsWidget({super.key});

  @override
  State<TransactionsWidget> createState() => _TransactionsWidgetState();
}

class _TransactionsWidgetState extends State<TransactionsWidget> {
  bool isFetchingTransactions = false;
  final TextEditingController amountController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();

  List<Transaction> transactions = [];
  String? fetchError;
  final TransactionService transactionService = TransactionService();

  // Define a dynamic label here
  String label = "My Account Balance"; // Default value for the label

  @override
  void initState() {
    super.initState();
    // Fetch transactions when the widget is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchTransactions();
    });
  }

  Future<void> fetchTransactions() async {
    setState(() {
      isFetchingTransactions = true;
    });

    try {
      // Assuming you want to fetch transactions for a specific user, you can pass the userId here
      final fetchedTransactions = await transactionService.fetchTransactions('userId'); // Replace with actual userId
      setState(() {
        transactions = fetchedTransactions;
        isFetchingTransactions = false;
      });
    } catch (error) {
      setState(() {
        isFetchingTransactions = false;
        fetchError = 'Failed to load transactions. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    if (isFetchingTransactions) {
      body = const LoadingScreen(
        information: 'Fetching transactions...',
      );
    } else if (transactions.isNotEmpty) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BalanceCardWidget(
            phoneController: phoneController,
            amountController: amountController,
            label: label, // Pass the dynamic label here
          ),
          Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              'Transactions',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: GoogleFonts.poppins().fontFamily,
              ),
            ),
          ),
          const Divider(
            color: kprimaryGreen,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: transactions.length,
              itemBuilder: (context, index) {
                int reverseIndex = transactions.length - index - 1;

                return TransactionTile(
                  transaction: transactions[reverseIndex],
                );
              },
            ),
          ),
        ],
      );
    } else if (fetchError != null) {
      body = Center(
        child: Text(fetchError ?? ''),
      );
    } else {
      body = Center(
        child: const Text('No transactions found.'),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Financial Statements'),
      ),
      body: body,
    );
  }

  @override
  void dispose() {
    super.dispose();
  }
}
