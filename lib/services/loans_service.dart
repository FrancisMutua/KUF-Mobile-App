import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:kuf/models/contributions_model.dart';
import 'package:kuf/models/loan_model.dart';
import 'package:kuf/services/user_service.dart';
import '../models/user_model.dart';

class LoansService {
  final CollectionReference loansCollection =
  FirebaseFirestore.instance.collection("Loans");
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? get currentUser => _auth.currentUser;

  // Fetch users from the Firestore collection
  Future<List<LoanModel>> fetchLoans() async {
    // Get all documents from the "Users" collection
    String? userEmail=currentUser?.email;
    QuerySnapshot snapshot = await loansCollection.orderBy("id",descending: true).get();
    // Map the documents to UserModel objects
    return snapshot.docs
        .where((doc) => doc.id.startsWith("$userEmail-"))
        .map((doc) => LoanModel.fromJson(doc.data() as Map<String, dynamic>))
        .toList();
  }

  // Fetch users from the Firestore collection
  Future<List<LoanModel>?> fetchLoansApprovals() async {
    String? userEmail=currentUser?.email;
    List<UserModel> users = await UserService().fetchUsers();

    UserModel loggedinuserdetails = users.firstWhere(
          (user) => user.email == userEmail,
      orElse: () => UserModel(name: "", email: "", phone: "", role: ""),
    );
    String stagefilter='';
    if(loggedinuserdetails.role=="Secretary")
      stagefilter="First";
    else if(loggedinuserdetails.role=="Treasurer")
      stagefilter="Second";
    else if(loggedinuserdetails.role=="Chairman")
      stagefilter="Last";
    // Get all documents from the "Users" collection

    // Fetch documents where `approvalStage` matches `stagefilter`
    QuerySnapshot snapshot = await loansCollection
        .orderBy("id", descending: true)
        .get();

    // Map the documents to LoanModel objects, filtering further by user email
    List<LoanModel> list = snapshot.docs
        .where((doc) => doc.id.endsWith(userEmail!)) // Ensure userEmail is a string
        .map((doc) => LoanModel.fromJson(doc.data() as Map<String, dynamic>))
        .toList(); // Convert the Iterable to a List first

    list = list.where((l) => l.approvalStage == stagefilter).toList();

    return list;

  }
  // Insert user details into Firestore
  Future<void> insertLoans(LoanModel loanModel) async {
    await loansCollection.doc(loanModel.id).set(loanModel.toMap());
  }


  Future<void> updateLoan(String loanId, Map<String, dynamic> updateData) async {
  await FirebaseFirestore.instance
      .collection('Loans')
      .doc(loanId)
      .update(updateData); // Updates only specified fields

  }


}


