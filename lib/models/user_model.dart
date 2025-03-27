class UserModel {
  final String name;
  final String email;
  final String phone;
  final String role;


  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.role
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'],
      email: map['email'],
      phone: map['phone'],
      role: map['role'],
    );
  }
  // Convert UserModel to a Map
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'phone': phone,
      'role': role,
    };
  }
}
