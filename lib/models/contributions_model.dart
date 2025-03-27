class Contribution {
  String? id;
  String? userEmail;
  double? amount;
  String? status; // "Pending" or "Paid"
  DateTime? paymentDate;
  String? description;

  Contribution({
    this.id,
    this.userEmail,
    this.amount,
    this.paymentDate,
    this.status,
    this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'userEmail': userEmail,
      'amount': amount,
      'status': status,
      'paymentDate': paymentDate?.toIso8601String(), // Handle null case
      'description': description,
    };
  }

  factory Contribution.fromMap(Map<String, dynamic> map) {
    return Contribution(
      id: map['id'] as String?,
      userEmail: map['userEmail'] as String?,
      amount: (map['amount'] as num?)?.toDouble(), // Handle null and cast to double
      status: map['status'] as String?,
      paymentDate: map['paymentDate'] != null ? DateTime.tryParse(map['paymentDate']) : null,
      description: map['description'] as String?,
    );
  }
}
