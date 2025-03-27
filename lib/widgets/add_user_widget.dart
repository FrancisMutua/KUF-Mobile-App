import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kuf/models/user_model.dart';
import 'package:kuf/services/contributions_service.dart';
import 'package:kuf/utils/constants.dart';
import 'package:kuf/widgets/custom_elevated_button.dart';
import '../services/auth_service.dart';
import '../services/user_service.dart';
import 'CustomDropDownAppTextField.dart';
import 'custom_text_field.dart';

class AddUserWidget extends StatefulWidget {
  const AddUserWidget({super.key});

  @override
  _AddUserWidgetState createState() => _AddUserWidgetState();
}

class _AddUserWidgetState extends State<AddUserWidget> {
  final _formKey = GlobalKey<FormState>();
  AuthService authService = AuthService();
  String? _selectedRole;
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _roleController = TextEditingController();

  final UserService _userService = UserService();
  final ContributionsService _contributionsService = ContributionsService();
  bool _isLoading = false; // Flag for loading state

  Future<void> _submitUser() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true; // Set loading to true when submission starts
    });

    try {
      User? user = await authService.register(
        _emailController.text.trim(),
        "123456",
      );
      if (user != null) {
        UserModel userModel = UserModel(
          name: _nameController.text.trim(),
          email: _emailController.text.trim(),
          phone: _phoneController.text.trim(),
          role: _selectedRole ?? '', // Ensure it's not null
        );
        // Register on users table
        await _userService.insertUserDetails(userModel);
        //pass contributions for 2024
        await _contributionsService.addMonthlyContributionForGivenYear("2025",userModel.email);
        Navigator.pushReplacementNamed(context, '/home');
      }
    } catch (e) {
      Fluttertoast.showToast(
        msg: '$e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: kprimaryGreen,
        textColor: ksecondaryOrange,
        fontSize: 16.0,
      );
    } finally {
      setState(() {
        _isLoading = false; // Set loading to false after the operation is complete
      });
    }
  }

  @override
  @override
  Widget build(BuildContext context) {
    /*if (UserService.loggedInUserRole != "Admin") {
      return Center(
        child: Text(
          "You don't have permission to add a user.",
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Colors.red,
          ),
        ),
      );
    }*/

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Add New User',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            kSBox5H,
            AppTextField(
              controller: _nameController,
              labelText: 'Full Name',
              validator: (value) =>
              value == null || value.isEmpty ? "Name is required" : null,
            ),
            kSBox5H,
            AppTextField(
              controller: _emailController,
              labelText: 'Email',
              kType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Email is required";
                }
                final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                if (!emailRegex.hasMatch(value)) {
                  return "Enter a valid email";
                }
                return null;
              },
            ),
            kSBox5H,
            AppTextField(
              controller: _phoneController,
              labelText: 'Phone Number',
              kType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Phone number is required";
                }
                if (value.startsWith("254")) {
                  String remainingDigits = value.substring(3);
                  if (remainingDigits.length != 9) {
                    return "Phone number must have exactly 9 digits after 254";
                  }
                } else {
                  return "Phone number must start with '254'";
                }
                final phoneRegex = RegExp(r'^254\d{9}$');
                if (!phoneRegex.hasMatch(value)) {
                  return "Enter a valid phone number (e.g., 254746886654)";
                }
                return null;
              },
              onChanged: (value) {
                _formKey.currentState?.validate();
              },
            ),
            kSBox5H,
            DropDownAppTextField(
              labelText: 'Role',
              hintText: 'Select Role',
              validator: (value) =>
              value == null || value.isEmpty ? 'Role is required' : null,
              items: const [
                DropdownMenuItem(value: 'Chairman', child: Text('Chairman')),
                DropdownMenuItem(value: 'Member', child: Text('Member')),
                DropdownMenuItem(value: 'Treasurer', child: Text('Treasurer')),
                DropdownMenuItem(value: 'Secretary', child: Text('Secretary')),
                DropdownMenuItem(value: 'Admin', child: Text('Admin')),
              ],
              selectedValue: _selectedRole,
              onChanged: (value) {
                setState(() {
                  _selectedRole = value;
                });
              },
            ),
            kSBox10H,
            _isLoading
                ? Center(child: CircularProgressIndicator())
                : CustomElevatedBtnWidget(
              onPressed: _submitUser,
              label: "Submit",
            ),
          ],
        ),
      ),
    );
  }

}

