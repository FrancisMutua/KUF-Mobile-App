import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:kuf/widgets/app_logo.dart';
import 'package:kuf/widgets/transactions.dart';
import '../utils/constants.dart';
import '../widgets/approvals.dart';
import '../widgets/custom_elevated_button.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/home.dart';
import '../widgets/roles_permission_widget.dart';

/// Home Screen
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // PageController to manage PageView
  PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: _currentIndex != 0
          ? const SizedBox()
          : FloatingActionButton(
        foregroundColor: Colors.white,
        backgroundColor: kprimaryGreen,
        onPressed: () {

              showModalBottomSheet(
                backgroundColor: Colors.white,
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadiusDirectional.vertical(
                        top: Radius.circular(10))),
                context: context,
                builder: (context) {
                  return Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2, // Adjust padding as needed
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8), // Padding below the label
                          child: Center(
                            child: Text(
                              'Add User Details', // Label text
                              style: TextStyle(
                                fontSize: 20, // Adjust font size
                                fontWeight: FontWeight.bold, // Bold font
                                color: Colors.black, // Adjust color
                                fontFamily: 'Roboto', // Replace with your desired font family
                              ),
                            ),
                          ),
                        ),

                        Expanded(
                          child: ListView(
                            children: [
                              // Placeholder for error message
                              const SizedBox(),
                              AppTextField(
                                labelText: 'Enter Full Name',
                              ),
                              AppTextField(
                                onFieldSubmitted: (val) {
                                  // Placeholder for withdraw logic
                                },
                                kType: TextInputType.phone,
                                labelText: 'Enter Phone No',
                                suffixIcon: const Icon(
                                  Icons.phone,
                                ),
                              ),
                              AppTextField(
                                onFieldSubmitted: (val) {
                                  // Placeholder for withdraw logic
                                },
                                kType: TextInputType.phone,
                                labelText: 'Enter ID No',
                              ),
                              const CupertinoActivityIndicator(
                                color: ksecondaryOrange,
                                radius: 16,
                              ),
                              CustomElevatedBtnWidget(
                                label: 'Submit',
                                onPressed: () async {
                                  // Placeholder for adding user
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
        },
        child: const Icon(
          Icons.add,
        ),
      ),
      extendBody: true,
      appBar: AppBar(
        title: const Padding(
          padding:EdgeInsets.all(0),
          child: AppLogo(
            width: 200,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Badge(
              child: Icon(
                Icons.notifications,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          children: const <Widget>[
            // Add your widgets here
             HomeWidget(),
             ApprovalsWidget(),
             TransactionsWidget(),
             RolesPermissionWidget(),
          ],
        ),
      ),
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
          items: [bottomBarItemBuilder('Users', IconlyBold.home),
            bottomBarItemBuilder('Approvals', Icons.pending_actions_rounded),
            bottomBarItemBuilder('Transaction', IconlyBold.wallet),
            bottomBarItemBuilder('Setups', Icons.shield),
          ],
        ),
      ),
    );
  }

  BottomNavigationBarItem bottomBarItemBuilder(String label, IconData? icon) {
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


