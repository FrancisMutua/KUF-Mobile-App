class UserModel {
  final String name;
  final String role;
  final String totalContribution;

  UserModel({
    required this.name,
    required this.role,
    required this.totalContribution,
  });

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'],
      role: map['role'],
      totalContribution: map['totalContribution'],
    );
  }
}
