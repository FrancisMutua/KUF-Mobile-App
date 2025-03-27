import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

import '../models/contributions_model.dart';

class ContributionsService {
  final CollectionReference ledgerCollection =
  FirebaseFirestore.instance.collection("Contribution");
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  /// Fetch ledger transactions for a user
  Future<List<Contribution>> fetchLedgerEntries() async {
    String? userEmail = currentUser?.email;
    if (userEmail == null) return [];

    QuerySnapshot snapshot = await ledgerCollection.orderBy("id", descending: true).get();

    return snapshot.docs
        .where((doc) => doc.id.startsWith("$userEmail-")) // Filter docs where ID starts with userEmail
        .map((doc) => Contribution.fromMap(doc.data() as Map<String, dynamic>))
        .toList();
  }

  /// Add or update a contribution (debit)
  Future<void> addContribution(Contribution contribution) async {
    await ledgerCollection
        .doc('${contribution.userEmail}-${contribution.id}') // Use userEmail + id as the document key
        .set(contribution.toMap(), SetOptions(merge: true)); // Merge ensures partial updates
  }


  Future<void> addMonthlyContributionForGivenYear(String year, String email) async {
    for (int month = 1; month <= 12; month++) {
      String id = "$year-${month.toString().padLeft(2, '0')}"; // Format as YYYY-MM (e.g., 2024-01)

      Contribution contribution = Contribution(
        id: id,
        userEmail: email,
        status: 'Pending', // Set as Pending until paid
        amount: 1000.00,
        paymentDate: null, // No payment date until paid
        description: "Monthly Contribution for $id",
      );

      await ledgerCollection.doc('$email-$id').set(contribution.toMap()); // Store each contribution separately
    }
  }

  Future<double> getWalletBalance() async {
    DocumentReference docRef = FirebaseFirestore.instance.collection("AccountBalance").doc('KU');

    try {
      DocumentSnapshot snapshot = await docRef.get();
      if (snapshot.exists) {
        return (snapshot.data() as Map<String, dynamic>)["balance"] ?? 0.0;
      } else {
        return 0.0; // Return 0 if the document does not exist
      }
    } catch (e) {
      print("Error fetching wallet balance: $e");
      return 0.0;
    }
  }

  Future<void> incrementWallet(double amount) async {
    DocumentReference docRef = FirebaseFirestore.instance.collection("AccountBalance").doc('KU');

    FirebaseFirestore.instance.runTransaction((transaction) async {
      DocumentSnapshot snapshot = await transaction.get(docRef);

      if (!snapshot.exists) {
        // If the document does not exist, create it with the initial amount
        transaction.set(docRef, {"balance": amount});
      } else {
        // If the document exists, get the current balance
        double currentBalance = (snapshot.data() as Map<String, dynamic>)["balance"] ?? 0.0;
        double newBalance = currentBalance + amount;

        // Update Firestore with the new balance
        transaction.update(docRef, {"balance": newBalance});
      }
    }).catchError((error) {
      print("Failed to update wallet balance: $error");
    });
  }

}
