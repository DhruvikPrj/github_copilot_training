import 'package:flutter/foundation.dart';
import 'api_service.dart';
import '../constants/index.dart';

class UserService {
  final ApiService _api;

  UserService({ApiService? api}) : _api = api ?? ApiService();

  /// Login and return decoded response on success.
  Future<Map<String, dynamic>> login(String email, String password) async {
    final body = {'username': email, 'password': password};
    try {
      final resp = await _api.post(ApiEndpoints.login, body);
      if (resp is Map<String, dynamic>) return resp;
      return {'data': resp};
    } catch (e) {
      if (kDebugMode) debugPrint('login error: $e');
      rethrow;
    }
  }

  Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    final body = {'name': name, 'email': email, 'password': password};
    try {
      final resp = await _api.post(ApiEndpoints.register, body);
      if (resp is Map<String, dynamic>) return resp;
      return {'data': resp};
    } catch (e) {
      if (kDebugMode) debugPrint('register error: $e');
      rethrow;
    }
  }

  Future<List<dynamic>> fetchUsers() async {
    try {
      final resp = await _api.get(ApiEndpoints.users);
      if (resp is List) return resp;
      if (resp is Map && resp['data'] is List) {
        return resp['data'] as List<dynamic>;
      }
      return [];
    } catch (e) {
      if (kDebugMode) debugPrint('fetchUsers error: $e');
      rethrow;
    }
  }
}
