import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../constants/api_constants.dart';

class AuthService {
  static const _tokenKey = 'auth_token';
  static const _roleKey = 'auth_role';
  static const _userKey = 'auth_user';

  Future<Map<String, dynamic>> login(
      String email, String password, String role) async {
    final res = await http.post(
      Uri.parse(ApiConstants.loginEndpoint),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'email': email,
        'password': password,
        'role': role.toUpperCase(),
      }),
    );
    final data = jsonDecode(res.body);
    if (res.statusCode == 200) {
      await _saveSession(data);
      return data;
    }
    throw Exception(data['error'] ?? 'Erreur de connexion');
  }

  Future<Map<String, dynamic>> signup(Map<String, dynamic> payload) async {
    final res = await http.post(
      Uri.parse(ApiConstants.signupEndpoint),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(payload),
    );
    final data = jsonDecode(res.body);
    if (res.statusCode == 200 || res.statusCode == 201) {
      await _saveSession(data);
      return data;
    }
    throw Exception(data['error'] ?? 'Erreur lors de la création du compte');
  }

  Future<void> _saveSession(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();
    if (data['token'] != null) await prefs.setString(_tokenKey, data['token']);
    if (data['role'] != null) await prefs.setString(_roleKey, data['role']);
    await prefs.setString(_userKey, jsonEncode(data));
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<String?> getRole() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_roleKey);
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }
}
