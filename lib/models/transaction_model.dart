class Transaction {
  final String id;
  final double amount;
  final String documentType;
  final String date;

  Transaction({
    required this.id,
    required this.amount,
    required this.documentType,
    required this.date,
  });

  // Factory method to create a Transaction from JSON
  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'],
      amount: json['amount'],
      documentType: json['documentType'],
      date: json['date'],
    );
  }
}
