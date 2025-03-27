
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kuf/models/contributions_model.dart';
import 'package:kuf/models/loan_model.dart';
import 'package:kuf/models/user_model.dart';
import 'package:kuf/services/loans_service.dart';
import 'package:kuf/utils/constants.dart';
import 'package:kuf/widgets/custom_elevated_button.dart';
import '../services/contributions_service.dart';
import '../services/user_service.dart';
import 'CustomDropDownAppTextField.dart';
import 'custom_text_field.dart';

class AddLoanWidget extends StatefulWidget {
  const AddLoanWidget({super.key});

  @override
  _AddLoanWidgetState createState() => _AddLoanWidgetState();
}

class _AddLoanWidgetState extends State<AddLoanWidget> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _amountlController = TextEditingController();

  String? _paymentPeriod; // Store the selected user's email
  List<UserModel> _users = []; // List of users to populate the dropdown
  bool _isLoading = false; // Flag for loading state



  Future<void> _submitLoan() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true; // Show loading indicator
    });

    User? currentUser = FirebaseAuth.instance.currentUser; // Get the logged-in user

    try {
      List<UserModel> users = await UserService().fetchUsers();

      UserModel firstApprover = users.firstWhere(
            (user) => user.role == 'Secretary',
        orElse: () => UserModel(name: "", email: "", phone: "", role: ""),
      );
      UserModel secondApprover = users.firstWhere(
            (user) => user.role == 'Treasurer',
        orElse: () => UserModel(name: "", email: "", phone: "", role: ""),
      );
      UserModel lastApprover = users.firstWhere(
            (user) => user.role == 'Chairman',
        orElse: () => UserModel(name: "", email: "", phone: "", role: ""),
      );
      UserModel logedinuserDetails = users.firstWhere(
            (user) => user.email == currentUser?.email,
        orElse: () => UserModel(name: "", email: "", phone: "", role: ""),
      );

      LoanModel loanModel = LoanModel(
        amount: double.tryParse(_amountlController.text.trim()) ?? 0.0, // Default value 0.0 if parsing fails
        email: currentUser?.email ?? '', // Use the selected user's email
        paymentPeriod: _paymentPeriod ?? '',
        dateOfApplication: DateTime.now(),
        status: "Pending",
        dateOfApproval: DateTime(1970, 1, 1), // Default date to avoid null issue
        id: '${currentUser?.email ?? ''}-${firstApprover.email}',
        approvalStage: 'First',
        approverName: firstApprover.name,
        requesterName: logedinuserDetails.name,
        approverEmail: firstApprover.email,
      );

      await LoansService().insertLoans(loanModel);
      //Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Error: $e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: kprimaryGreen,
        textColor: ksecondaryOrange,
        fontSize: 16.0,
      );
    } finally {
      setState(() {
        _isLoading = false; // Hide loading indicator
      });
    }
  }


  @override
  void initState() {
    super.initState();
    _fetchUsers(); // Fetch users when the widget is initialized
  }

  // Fetch the users from the UserService
  Future<void> _fetchUsers() async {
    try {
      List<UserModel> users = await UserService().fetchUsers(); // Assuming you have a method to fetch users
      setState(() {
        _users = users;
      });
    } catch (e) {
      Fluttertoast.showToast(
        msg: 'Error fetching users: $e',
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        timeInSecForIosWeb: 3,
        backgroundColor: kprimaryGreen,
        textColor: ksecondaryOrange,
        fontSize: 16.0,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Request For A Loan',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            kSBox10H,
            AppTextField(
              controller: _amountlController,
              labelText: 'Amount',
              suffixIcon: Icon(Icons.money),
              kType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Amount is required";
                }
                return null;
              },
            ),
            kSBox5H,
            DropDownAppTextField(
              labelText: 'Payment Period',
              hintText: '--Select--',
              validator: (value) => (value == null || value.isEmpty)
                  ? 'Payment Period is required'
                  : null,
              items: const [
                DropdownMenuItem(value: '1', child: Text('1 Month')),
                DropdownMenuItem(value: '2', child: Text('2 Months')),
                DropdownMenuItem(value: '3', child: Text('3 Months')),
              ],
              onChanged: (value) {
                setState(() {
                  _paymentPeriod = value as String?; // Ensure type safety
                });
              },
            ),


            kSBox10H,
            _isLoading
                ? Center(
              child: CircularProgressIndicator(),
            ) // Show loading indicator
                : CustomElevatedBtnWidget(
              onPressed: _submitLoan,
              label: "Submit",
            ),
          ],
        ),
      ),
    );
  }
}
