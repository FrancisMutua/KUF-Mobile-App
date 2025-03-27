
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:kuf/services/user_service.dart';
import 'package:kuf/widgets/add_user_widget.dart';
import 'package:kuf/widgets/app_logo.dart';
import 'package:kuf/widgets/transactions.dart';
import '../services/auth_service.dart';
import '../utils/constants.dart';
import '../widgets/add_contribution_widget.dart';
import '../widgets/add_loan_widget.dart';
import '../widgets/approvals.dart';
import '../widgets/home.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

final AuthService _loginService = AuthService();

class _HomeScreenState extends State<HomeScreen> {
  PageController _pageController = PageController();
  int _currentIndex = 0;

  void reloadToPage(int pageIndex) {
    setState(() {
      _currentIndex = pageIndex;
      _pageController.jumpToPage(pageIndex); // Jump to the specified page
    });
  }
  User? currentUser = FirebaseAuth.instance.currentUser; // Get the logged-in user
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: (_currentIndex == 0 || _currentIndex == 2)
          ? FloatingActionButton(
        foregroundColor: Colors.white,
        backgroundColor: kprimaryGreen,
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) {
              if (_currentIndex == 0) {
                return AddUserWidget();
              } else if (_currentIndex == 2) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (UserService().getLoggedInUserRole() == "Admin")
                      ListTile(
                        leading: const Icon(Icons.account_balance_wallet),
                        title: const Text('Add Contribution'),
                        onTap: () {
                          Navigator.pop(context);
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                            ),
                            builder: (context) => AddContributionWidget(),
                          );
                        },
                      ),
                    ListTile(
                      leading: const Icon(Icons.attach_money),
                      title: const Text('Add Loan'),
                      onTap: () {
                        Navigator.pop(context);
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          builder: (context) => AddLoanWidget(),
                        );
                      },
                    ),
                  ],
                );

              }
              return const SizedBox();
            },
          );
        },

        child: const Icon(Icons.add),
      )
          : const SizedBox(), // Hides the button for other indices


      extendBody: true,

      // Header Section
      body: Column(
        children: [
          // Header with weighted layout
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const AppLogo(width: 200),
                  IconButton(
                    onPressed: () {
                      showMenu(
                        context: context,
                        position: RelativeRect.fromLTRB(50, 96, 10, 0),
                        items: [
                          PopupMenuItem(
                            enabled: false,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Text(
                                  'Profile',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  currentUser?.email ?? 'No Email', // Ensures a default value if email is null
                                  style: const TextStyle(color: ksecondaryOrange),
                                ),

                                TextButton(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    _loginService.logout(context);
                                  },
                                  style: TextButton.styleFrom(
                                    foregroundColor: kprimaryGreen,
                                    textStyle: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontFamily: 'Roboto', // Clean and modern (default on Android)

                                    ),
                                  ),
                                  child: const Text('Logout'),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                    icon: const Icon(Icons.person, color: kprimaryGreen),
                  ),
                ],
              ),
            ),
          ),

          // Body Section
          Expanded(
            flex: 8,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                children: const <Widget>[
                  HomeWidget(),
                  ApprovalsWidget(),
                  TransactionsWidget(),
                ],
              ),
            ),
          ),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: kprimaryGreen,
          splashFactory: NoSplash.splashFactory,
        ),
        child: BottomNavigationBar(
          unselectedItemColor: Colors.white,
          selectedItemColor: ksecondaryOrange,
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
            _pageController.jumpToPage(index);
          },
          items: [
            bottomBarItemBuilder('Users', IconlyBold.home),
            bottomBarItemBuilder('Approvals', Icons.pending_actions_rounded),
            bottomBarItemBuilder('Transaction', IconlyBold.wallet),
           /* bottomBarItemBuilder('Setups', Icons.shield),*/
          ],
        ),
      ),
    );
  }


  BottomNavigationBarItem bottomBarItemBuilder(String label,
      IconData ? icon) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      label: label,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}






