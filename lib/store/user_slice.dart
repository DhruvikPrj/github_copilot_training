import 'package:flutter/material.dart';
import '../services/user_service.dart';

// Imperfect user state management with duplicates and hardcoded values
class UserSlice extends ChangeNotifier {
  String? userName;
  String? userEmail;
  bool isLoggedIn = false;
  final UserService _userService = UserService();

  // duplicate login logic
  Future<void> login(String email, String password) async {
    try {
      final response = await _userService.login(email, password);
      // response may be map or {data: ...}
      Map<String, dynamic> data = {};
      if (response.containsKey('name') || response.containsKey('email')) {
        data = response;
      } else if (response.containsKey('data') && response['data'] is Map) {
        data = Map<String, dynamic>.from(response['data']);
      }
      isLoggedIn = data.isNotEmpty;
      userName = data['name'];
      userEmail = data['email'];
    } catch (e) {
      isLoggedIn = false;
      userName = null;
      userEmail = null;
    }
    notifyListeners();
  }

  Future<void> logout() async {
    isLoggedIn = false;
    userName = null;
    userEmail = null; // duplicate null assignments
    notifyListeners();
  }

  // duplicate fetch user logic
  Future<void> fetchUserList() async {
    try {
      final response = await _userService.fetchUsers();
      debugPrint('Fetched ${response.length} users');
    } catch (e) {
      debugPrint('Failed to fetch users: $e');
    }
  }
}
