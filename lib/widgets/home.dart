import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'balance_card.dart';
import '../utils/constants.dart';
import 'loading.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  String label = "Account Balance";
  double amount = 0.00;
  bool isFetchingUsers = false;
  bool isFetchingBalance = true; // Add balance fetching state
  List<UserModel> users = [];
  String? fetchError;
  final UserService userService = UserService();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchUsers();
      fetchWalletBalance(); // Fetch wallet balance when the widget loads
    });
  }

  /// Fetch wallet balance from Firestore
  Future<void> fetchWalletBalance() async {
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection("AccountBalance")
          .doc('KU')
          .get();

      if (snapshot.exists) {
        setState(() {
          amount = (snapshot.data() as Map<String, dynamic>)["balance"] ?? 0.0;
          isFetchingBalance = false;
        });
      } else {
        setState(() {
          amount = 0.0;
          isFetchingBalance = false;
        });
      }
    } catch (e) {
      print("Error fetching wallet balance: $e");
      setState(() {
        amount = 0.0;
        isFetchingBalance = false;
      });
    }
  }

  Future<void> fetchUsers() async {
    setState(() {
      isFetchingUsers = true;
    });

    try {
      final fetchedUsers = await userService.fetchUsers();
      setState(() {
        users = fetchedUsers;
        isFetchingUsers = false;
      });
    } catch (error) {
      setState(() {
        isFetchingUsers = false;
        fetchError = 'Failed to load users. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 1, // Weight for the card
            child: isFetchingBalance
                ? const LoadingScreen(information: "Fetching balance...")
                : BalanceCardWidget(
              phoneController: phoneController,
              amountController: amountController,
              label: label,
              amount: amount,
            ),
          ),

          kSBox30V,

          // Members title
          Text(
            'Members',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const Divider(color: kprimaryGreen),

          // User list section
          Expanded(
            flex: 5,
            child: Builder(
              builder: (context) {
                if (isFetchingUsers) {
                  return const LoadingScreen(information: 'Fetching users...');
                } else if (users.isEmpty && fetchError == null) {
                  return _noUsersFound();
                } else if (fetchError != null) {
                  return _errorScreen();
                } else {
                  return _userListView();
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _userListView() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 60),
      itemCount: users.length,
      itemBuilder: (context, index) {
        final user = users[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // First Row: Name & Phone
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Name:',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            Text(
                              user.name,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Phone:',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            Text(
                              user.phone,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  kSBox5V, // Add vertical spacing

                  // Second Row: Role & Email
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Role:',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            Text(
                              user.role,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Email:',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            Text(
                              user.email,
                              style: const TextStyle(fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _noUsersFound() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          kSBox20V,
          const Text(
            'No users found at the moment.',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _errorScreen() {
    return Center(
      child: Text(
        fetchError ?? 'An error occurred.',
        style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
      ),
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
