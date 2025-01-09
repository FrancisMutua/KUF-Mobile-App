import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/transaction_model.dart'; // Import the transaction model

class TransactionService {
  final String baseUrl = 'https://your-api-url.com'; // Replace with your actual API endpoint

  // Dummy data to simulate the response
  Future<List<Transaction>> fetchTransactions(String userId) async {
    // Simulating a delay as if it's fetching from an API
    await Future.delayed(const Duration(seconds: 2));

    // Dummy response data
    final List<dynamic> dummyResponse = [
      {
        "id": "1",
        "amount": 1500.0,
        "documentType": "Payment",
        "date": "2025-01-01"
      },
      {
        "id": "2",
        "amount": -200.0,
        "documentType": "Withdrawal",
        "date": "2025-01-02"
      },
      {
        "id": "3",
        "amount": 3000.0,
        "documentType": "Payment",
        "date": "2025-01-03"
      },
      {
        "id": "4",
        "amount": -150.0,
        "documentType": "Withdrawal",
        "date": "2025-01-04"
      },
    ];

    // Return a list of transactions by mapping the dummy data to Transaction model
    return dummyResponse
        .map((transactionData) => Transaction.fromJson(transactionData))
        .toList();
  }
}
