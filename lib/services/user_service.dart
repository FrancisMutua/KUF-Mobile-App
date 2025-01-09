import 'dart:async';
import '../models/user_model.dart';

class UserService {
  Future<List<UserModel>> fetchUsers() async {
    // Simulate a delay (e.g., fetching from an API)
    await Future.delayed(Duration(seconds: 2));

    // Example data
    return [
      UserModel(name: 'Francis Mutua', role: 'Member', totalContribution: 'KES 5000'),
      UserModel(name: 'Omondi James', role: 'Chairman', totalContribution: 'KES 3500'),
      UserModel(name: 'Kiondu Mboya', role: 'Secretary', totalContribution: 'KES 2000'),
      UserModel(name: 'Nicholus Mbuthya', role: 'Member', totalContribution: 'KES 10000'),
      UserModel(name: 'Kiondu Moya', role: 'Secretary', totalContribution: 'KES 2000'),
      UserModel(name: 'Francis Mutua', role: 'Member', totalContribution: 'KES 5000'),
    ];
  }
}
