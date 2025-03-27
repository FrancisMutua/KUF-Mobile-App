import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:kuf/models/contributions_model.dart';
import 'package:kuf/models/loan_model.dart';
import 'package:kuf/services/contributions_service.dart';
import 'package:kuf/services/loans_service.dart';
import '../utils/constants.dart';
import 'contribution_tile.dart';
import 'loan_tile.dart';
import 'loading.dart';

class TransactionsWidget extends StatefulWidget {
  const TransactionsWidget({super.key});

  @override
  State<TransactionsWidget> createState() => _TransactionsWidgetState();
}

class _TransactionsWidgetState extends State<TransactionsWidget> {
  bool isFetchingTransactions = false;
  bool isToggling = false;
  bool showContributions = true;
  List<Contribution> contributions = [];
  List<LoanModel> loans = [];
  String? fetchError;
  ContributionsService transactionService = ContributionsService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchTransactions();
    });
  }

  Future<void> fetchTransactions() async {
    setState(() {
      isFetchingTransactions = true;
    });

    try {
      final fetchedContributions = await transactionService.fetchLedgerEntries();
      final fetchedLoans = await LoansService().fetchLoans();
      setState(() {
        contributions = fetchedContributions;
        loans = fetchedLoans;
        isFetchingTransactions = false;
      });
    } catch (e) {
      setState(() {
        isFetchingTransactions = false;
        fetchError = 'Failed to load. Please try again later.';
      });
      Fluttertoast.showToast(
        msg: '$e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: kprimaryGreen,
        textColor: ksecondaryOrange,
        fontSize: 16.0,
      );
    }
  }

  Future<void> toggleView(bool showContributionsTab) async {
    setState(() {
      isToggling = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      showContributions = showContributionsTab;
      isToggling = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    double totalContributions = contributions
        .where((c) => c.status == 'Paid')
        .fold(0.0, (sum, item) => sum + (item.amount ?? 0.0));

    Widget body;

    if (isFetchingTransactions) {
      body = const LoadingScreen(information: 'Fetching transactions...');
    } else if (isToggling) {
      body = const LoadingScreen(information: 'Loading...');
    } else if (contributions.isNotEmpty || loans.isNotEmpty) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                GestureDetector(
                  onTap: () => toggleView(true),
                  child: Text(
                    'Contributions',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: showContributions ? kprimaryGreen : Colors.grey,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => toggleView(false),
                  child: Text(
                    'Loans',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: !showContributions ? kprimaryGreen : Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: kprimaryGreen),
          if (showContributions)
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.all(12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Text(
                      'Total Contributions',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Padding(
                      padding: const EdgeInsets.only(left: 16.0), // Adjust margin as needed
                      child: Text(
                        'KES. ${totalContributions.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    )

                  ],
                ),
              ),
            ),
          Expanded(
            child: ListView.builder(
              itemCount: showContributions ? contributions.length : loans.length,
              itemBuilder: (context, index) {
                int reverseIndex = showContributions
                    ? contributions.length - index - 1
                    : loans.length - index - 1;

                return showContributions
                    ? ContributionTile(contribution: contributions[reverseIndex])
                    : LoanTile(loan: loans[reverseIndex]);
              },
            ),
          ),
        ],
      );
    } else if (fetchError != null) {
      body = Center(child: Text(fetchError ?? 'No transactions available at the moment.'));
    } else {
      body = const Center(child: Text('No transactions found.'));
    }

    return Scaffold(body: body);
  }
}
