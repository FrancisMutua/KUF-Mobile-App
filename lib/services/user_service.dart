import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/user_model.dart';
import 'auth_service.dart';

class UserService {
  final CollectionReference usersCollection =
  FirebaseFirestore.instance.collection("Users");

  // Fetch users from the Firestore collection
  Future<List<UserModel>> fetchUsers() async {
      // Get all documents from the "Users" collection
      QuerySnapshot snapshot = await usersCollection.get();
      // Map the documents to UserModel objects
      return snapshot.docs.map((doc) {
        return UserModel.fromMap(doc.data() as Map<String, dynamic>);
      }).toList();

  }
  static String? loggedInUserRole; // Store the role globally
  // Fetch users from the Firestore collection
  Future<void> getLoggedInUserRole() async {

    // Get all documents from the "Users" collection
    QuerySnapshot snapshot = await usersCollection.get();
    // Map the documents to UserModel objects
    List<UserModel> result= snapshot.docs.map((doc) {
      return UserModel.fromMap(doc.data() as Map<String, dynamic>);
    }).toList();
    UserModel myuser= result.where((user)=>user.email==AuthService().getLoggedUserEmail()) as UserModel;
    loggedInUserRole=myuser.role;
  }

  // Insert user details into Firestore
  Future<void> insertUserDetails(UserModel userModel) async {
      // Add user to Firestore collection
      await usersCollection.doc(userModel.email).set(userModel.toMap());

  }
}
