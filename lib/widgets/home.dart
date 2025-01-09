import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'balance_card.dart';
import '../utils/constants.dart';
import 'loading.dart';
import '../models/user_model.dart'; // Import the UserModel
import '../services/user_service.dart'; // Import the UserService

class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  // Define a dynamic label here
  String label = "Account Balance";

  bool isFetchingUsers = false;
  List<UserModel> users = [];
  String? fetchError;
  final UserService userService = UserService();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchUsers();
    });
  }

  Future<void> fetchUsers() async {
    setState(() {
      isFetchingUsers = true;
    });

    try {
      // Fetch users using the service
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
    Widget body;

    if (isFetchingUsers) {
      body = const LoadingScreen(
        information: 'Fetching users...',
      );
    } else if (users.isNotEmpty) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BalanceCardWidget(
            phoneController: phoneController,
            amountController: amountController,
            label: label,
          ),
          Padding(
            padding: const EdgeInsets.only(top: 15),
            child: Text(
              'Members',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontFamily: GoogleFonts.poppins().fontFamily,
              ),
            ),
          ),
          const Divider(
            color: kprimaryGreen,
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 100),
              itemCount: users.length,
              itemBuilder: (context, index) {
                final user = users[index];
                return Column(
                  children: [
                    InkWell(
                      splashFactory: NoSplash.splashFactory,
                      onTap: () {
                        // Navigate to user detail screen
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: Row(
                          children: [
                            kSBox10H,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Name: ${user.name}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                Text(
                                  'Role: ${user.role}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(color: Colors.green),
                                ),
                              ],
                            ),
                            const Spacer(),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Total Contributions: ${user.totalContribution}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Divider(),
                  ],
                );
              },
            ),
          ),
        ],
      );
    } else if (users.isEmpty) {
      body = Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/not_found.png',
              height: 200,
            ),
            kSBox20V,
            const Text(
              'No users found at the moment.',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    } else {
      body = Center(
        child: Text(fetchError ?? ''),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: body,
    );
  }

  @override
  void dispose() {
    amountController.dispose();
    phoneController.dispose();
    super.dispose();
  }
}
