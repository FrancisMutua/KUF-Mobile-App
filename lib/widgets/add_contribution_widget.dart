
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kuf/models/contributions_model.dart';
import 'package:kuf/models/user_model.dart';
import 'package:kuf/utils/constants.dart';
import 'package:kuf/widgets/custom_elevated_button.dart';
import '../screens/home.dart';
import '../services/contributions_service.dart';
import '../services/user_service.dart';
import 'CustomDropDownAppTextField.dart';
import 'custom_text_field.dart';

class AddContributionWidget extends StatefulWidget {
  const AddContributionWidget({super.key});

  @override
  _AddContributionsWidgetState createState() => _AddContributionsWidgetState();
}

class _AddContributionsWidgetState extends State<AddContributionWidget> {
  final _formKey = GlobalKey<FormState>();

  ContributionsService contributionsService = ContributionsService();
  final TextEditingController _userController = TextEditingController();
  final TextEditingController _amountlController =  TextEditingController(text: "1000.00");
  final TextEditingController _monthAndYear = TextEditingController();
  final TextEditingController _paymentDateController = TextEditingController();

  String? _selectedUserEmail; // Store the selected user's email
  String? _selectedMonth; // Store the selected user's email
  List<UserModel> _users = []; // List of users to populate the dropdown
  late List<Contribution> _contributions = []; // List of users to populate the dropdown
  bool _isLoading = false; // Flag for loading state
  List<Contribution> _filteredContributions = [];
  // Method to show the date picker
  Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        controller.text = "${picked.toLocal()}".split(' ')[0]; // Format date as yyyy-mm-dd
      });
    }
  }

  Future<void> _submitContribution() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true; // Set loading to true when submission starts
    });

    try {
      String? email = await _selectedUserEmail; // Await the Future value

      if (email == null || email.isEmpty) {
        throw Exception("User email cannot be empty.");
      }

      Contribution contribution = Contribution(
        id:_selectedMonth,
        userEmail: email,
        status: 'Paid',// Now it's a valid string
        amount: double.tryParse(_amountlController.text.trim()) ?? 0.0,
        paymentDate: DateTime.now(),
        description: "Monthly Payment"
      );

      // Register on users table
      await contributionsService.addContribution(contribution);
      await contributionsService.incrementWallet(contribution.amount??0.0);
      //Navigator.pushReplacementNamed(context, '/home');

    }
    catch (e) {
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
  void initState() {
    super.initState();
    _fetchUsers(); // Fetch users when the widget is initialized
  }

  // Fetch the users from the UserService
  Future<void> _fetchUsers() async {
    try {
      List<Contribution> contributions = await ContributionsService().fetchLedgerEntries(); // Assuming you have a method to fetch users
      List<UserModel> users = await UserService().fetchUsers(); // Assuming you have a method to fetch users
      setState(() {
        _users = users;
        _contributions=contributions;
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
              'Add New Contribution',
              style: GoogleFonts.poppins(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            kSBox5H,

            DropDownAppTextField(
              labelText: 'User',
              hintText: 'Select User',
              validator: (value) =>
              value == null || value.isEmpty ? 'User is required' : null,
              items: _users.map((user) => DropdownMenuItem<String>(
                value: user.email,
                child: Text(user.name),
              )).toList(),
              selectedValue: _selectedUserEmail,
              onChanged: (value) {
                setState(() {
                  _selectedUserEmail = value;
                  _selectedMonth = null; // Reset month selection

                  // Filter pending contributions for the selected user
                  _filteredContributions = _contributions
                      .where((contribution) =>
                  contribution.status == 'Pending' &&
                      contribution.userEmail == _selectedUserEmail)
                      .toList();
                });
              },
            ),

            kSBox5H, // Spacing

            DropDownAppTextField(
              labelText: 'Payment Month',
              hintText: 'Select Month',
              validator: (value) =>
              value == null || value.isEmpty ? 'Month is required' : null,
              items: _filteredContributions
                  .map((contribution) => DropdownMenuItem<String>(
                value: contribution.id,
                child: Text(contribution.id!), // Display YYYY-MM
              ))
                  .toList(),
              selectedValue: _selectedMonth,
              onChanged: (value) {
                setState(() {
                  _selectedMonth = value;

                  // Find the selected contribution by ID
                  final selectedContribution = _filteredContributions.firstWhere(
                        (contribution) => contribution.id == value,
                    orElse: () => Contribution(
                      id: '',
                      userEmail: '',
                      status: 'Pending',
                      amount: 0.0,
                      paymentDate: null,
                      description: '',
                    ),
                  );

                  _monthAndYear.text = selectedContribution.id ?? ''; // Set YYYY-MM
                });
              },
            ),
            kSBox5H,
            AppTextField(
              controller: _amountlController,
              labelText: 'Amount',
              readOnly: true,
              kType: TextInputType.number,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Amount is required";
                }
                return null;
              },
            ),
            /*kSBox5H,
            AppTextField(
              controller: _paymentDateController,
              labelText: 'Date Of Payment',
              kType: TextInputType.datetime,
              readOnly: true, // Make it read-only to show the date picker
              onPressed: () => _selectDate(context, _paymentDateController), // Trigger the date picker when tapped
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Date Of Payment is required";
                }
                return null;
              },
            ),
            kSBox5H,
            AppTextField(
              controller: _deadlneDateController,
              labelText: 'Deadline Date',
              kType: TextInputType.datetime,
              readOnly: true, // Make it read-only to show the date picker
              onPressed: () => _selectDate(context, _deadlneDateController), // Trigger the date picker when tapped
              validator: (value) => value == null || value.isEmpty
                  ? "Deadline Date is required"
                  : null,
            ),
            kSBox10H,*/
            _isLoading
                ? Center(
              child: CircularProgressIndicator(),
            ) // Show loading indicator
                : CustomElevatedBtnWidget(
              onPressed: _submitContribution,
              label: "Submit",
            ),
          ],
        ),
      ),
    );
  }
}
