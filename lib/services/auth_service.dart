import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';


class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
// Get currently logged-in user's email
  Future<String?> getLoggedUserEmail() async {
    User? user = _auth.currentUser;
    return user?.email;
  }


  Future<User?> login(String email, String password) async {

      UserCredential userCredential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      User? user = userCredential.user;
      return user;
  }
  Future<User?> register(String email, String password) async {
      // Create user with email and password
      UserCredential userCredential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      // Get the user from userCredential
      User? user = userCredential.user;
      return user;
  }
  Future<void> logout(BuildContext context) async {
    await _auth.signOut(); // Ensure this logs out the user
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }



}
