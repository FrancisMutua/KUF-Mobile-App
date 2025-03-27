import 'package:cloud_firestore/cloud_firestore.dart';

class LoanModel {
  final String? id;
  final String? email;
  final double? amount;
  final String? paymentPeriod;
  final DateTime? dateOfApplication;
  late final String? status;
  late final String? approvalStage;
  late final String? approverName;
  final String? requesterName;
  final String? approverEmail;
  late final DateTime? dateOfApproval;

  LoanModel({
    this.id,
    this.email,
    this.amount,
    this.paymentPeriod,
    this.dateOfApplication,
    this.status,
    this.approvalStage,
    this.approverName,
    this.requesterName,
    this.approverEmail,
    this.dateOfApproval,
  });

  // Factory method to create a LoanModel from JSON
  factory LoanModel.fromJson(Map<String, dynamic> json) {
    return LoanModel(
      id: json['id'] as String?,
      email: json['email'] as String?,
      amount: (json['amount'] as num?)?.toDouble(), // Handle int/double safely
      paymentPeriod: json['paymentPeriod'] as String?,
      dateOfApplication: json['dateOfApplication'] is Timestamp
          ? (json['dateOfApplication'] as Timestamp).toDate() // Firestore Timestamp
          : (json['dateOfApplication'] != null
          ? DateTime.tryParse(json['dateOfApplication'])
          : null), // Convert string to DateTime
      status: json['status'] as String?,
      approvalStage: json['approvalStage'] as String?,
      approverName: json['approverName'] as String?,
      requesterName: json['requesterName'] as String?,
      approverEmail: json['approverEmail'] as String?,
      dateOfApproval: json['dateOfApproval'] is Timestamp
          ? (json['dateOfApproval'] as Timestamp).toDate() // Firestore Timestamp
          : (json['dateOfApproval'] != null
          ? DateTime.tryParse(json['dateOfApproval'])
          : null), // Convert string to DateTime
    );
  }

  // Convert LoanModel to a map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'email': email,
      'amount': amount,
      'paymentPeriod': paymentPeriod,
      'dateOfApplication': dateOfApplication != null
          ? Timestamp.fromDate(dateOfApplication!)
          : null, // Convert DateTime to Firestore Timestamp
      'dateOfApproval': dateOfApproval != null
          ? Timestamp.fromDate(dateOfApproval!)
          : null, // Convert DateTime to Firestore Timestamp
      'status': status,
      'approvalStage': approvalStage,
      'approverName': approverName,
      'requesterName': requesterName,
      'approverEmail': approverEmail,
    };
  }
}
