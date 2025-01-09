import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/roles_model.dart';
import '../services/roles_service.dart';
import '../utils/constants.dart';
import 'loading.dart';

class RolesPermissionWidget extends StatefulWidget {
  const RolesPermissionWidget({super.key});

  @override
  State<RolesPermissionWidget> createState() => _RolesPermissionWidgetState();
}

class _RolesPermissionWidgetState extends State<RolesPermissionWidget> {
  bool isFetchingRoles = false;
  List<RoleModel> roles = [];
  String? fetchError;
  final RolesService rolesService = RolesService();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      fetchRoles();
    });
  }

  Future<void> fetchRoles() async {
    setState(() {
      isFetchingRoles = true;
    });

    try {
      // Fetch roles using the service
      final fetchedRoles = await rolesService.fetchRoles();
      setState(() {
        roles = fetchedRoles;
        isFetchingRoles = false;
      });
    } catch (error) {
      setState(() {
        isFetchingRoles = false;
        fetchError = 'Failed to load roles. Please try again.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    if (isFetchingRoles) {
      body = const LoadingScreen(
        information: 'Fetching roles...',
      );
    } else if (roles.isNotEmpty) {
      body = SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Text(
                'Roles and Permissions',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: GoogleFonts.poppins().fontFamily,
                ),
              ),
            ),
            const Divider(
              color: kprimaryGreen,
            ),
            SizedBox(
              height: 300, // Adjust the height as needed for scrollable content
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 100),
                itemCount: roles.length,
                itemBuilder: (context, index) {
                  final role = roles[index];
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 1,
                              child: Text(
                                role.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: ksecondaryOrange,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 3,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: role.modules.map((module) {
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          module.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                            color: kprimaryGreen,
                                          ),
                                        ),
                                        Row(
                                          children: [
                                            _buildPermissionCheckbox('Create', module.create),
                                            _buildPermissionCheckbox('Read', module.read),
                                            _buildPermissionCheckbox('Update', module.update),
                                          ],
                                        ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 15),
              child: Text(
                'Approvals Setup',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: GoogleFonts.poppins().fontFamily,
                ),
              ),
            ),
            const Divider(
              color: kprimaryGreen,
            ),
            SizedBox(
              height: 300, // Adjust height for the ListView
              child: ListView.builder(
                padding: const EdgeInsets.only(bottom: 100),
                itemCount: 1, // Display all roles
                itemBuilder: (context, index) {
                  final role = roles[index];
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              flex: 3,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: role.modules.map((module) {
                                    return Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Display module name
                                        Text(
                                          module.name,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                            color: Colors.black,
                                          ),
                                        ),
                                        // Create the hierarchical roles structure
                                        Row(
                                          children: [
                                            // Display role "Super"
                                            _buildPermissionCheckbox('Super', true),
                                            const Icon(
                                              Icons.arrow_forward,
                                              color: ksecondaryOrange, // Customize your color
                                            ),
                                            // Display role "Member"
                                            _buildPermissionCheckbox('Member', true),
                                            const Icon(
                                              Icons.arrow_forward,
                                              color: ksecondaryOrange, // Customize your color
                                            ),
                                            // Display role "Chairman"
                                            _buildPermissionCheckbox('Chairman', true),
                                          ],
                                        ),
                                      ],
                                    );
                                  }).toList(),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),


          ],
        ),
      );

    } else if (roles.isEmpty) {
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
              'No roles found at the moment.',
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
        //title: const Text('Roles and Permissions'),
      ),
      body: body,
    );
  }

  Widget _buildPermissionCheckbox(String label, bool value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Checkbox(
          value: value,
          onChanged: (bool? newValue) {
            // Update the permission state here if needed
          },
        ),
        Text(
          label,
          style: const TextStyle(fontSize: 12),
        ),
      ],
    );
  }
}
