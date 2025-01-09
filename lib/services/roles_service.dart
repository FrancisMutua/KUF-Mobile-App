
import '../models/roles_model.dart';

class RolesService {
  Future<List<RoleModel>> fetchRoles() async {
    // Simulate fetching roles from an API or database
    await Future.delayed(const Duration(seconds: 2));

    return [
      RoleModel(
        name: 'Super',
        modules: [
          Module(name: 'Users', create: true, read: true, update: true, delete: false),
          Module(name: 'Transactions', create: true, read: true, update: true, delete: false),
          Module(name: 'Roles/Permissions', create: true, read: true, update: true, delete: false),
          Module(name: 'Approval Setups', create: true, read: true, update: true, delete: false),
        ],
      ),
      RoleModel(

        name: 'Chairman',
        modules: [
          Module(name: 'Users', create: false, read: true, update: false, delete: false),
          Module(name: 'Transactions', create: false, read: true, update: false, delete: false),
          Module(name: 'Roles/Permissions', create: false, read: true, update: false, delete: false),
          Module(name: 'Approval Setups', create: false, read: true, update: false, delete: false),
        ],
      ),
      RoleModel(
        name: 'Secretary',
        modules: [
          Module(name: 'Users', create: false, read: true, update: false, delete: false),
          Module(name: 'Transactions', create: false, read: true, update: false, delete: false),
          Module(name: 'Roles/Permissions', create: false, read: true, update: false, delete: false),
          Module(name: 'Approval Setups', create: false, read: true, update: false, delete: false),
        ],
      ),
      RoleModel(
        name: 'Treasurer',
        modules: [
          Module(name: 'Users', create: false, read: true, update: false, delete: false),
          Module(name: 'Transactions', create: false, read: true, update: false, delete: false),
          Module(name: 'Roles/Permissions', create: false, read: true, update: false, delete: false),
          Module(name: 'Approval Setups', create: false, read: true, update: false, delete: false),
        ],
      ),
      RoleModel(
        name: 'Member',
        modules: [
          Module(name: 'Users', create: false, read: true, update: false, delete: false),
          Module(name: 'Transactions', create: false, read: true, update: false, delete: false),
          Module(name: 'Roles/Permissions', create: false, read: true, update: false, delete: false),
          Module(name: 'Approval Setups', create: false, read: true, update: false, delete: false),
        ],
      ),

    ];
  }
}
