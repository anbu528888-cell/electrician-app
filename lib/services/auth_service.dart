import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UserModel {
  final String name;
  final String email;
  final String phone;
  final String role; // 'customer' or 'admin'

  UserModel({
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
  });

  Map<String, dynamic> toMap() => {
        'name': name,
        'email': email,
        'phone': phone,
        'role': role,
      };

  factory UserModel.fromMap(Map<String, dynamic> m) => UserModel(
        name: m['name'],
        email: m['email'],
        phone: m['phone'],
        role: m['role'],
      );
}

class AuthService {
  static const _usersKey = 'users';
  static const _currentKey = 'current_user';

  static Future<bool> signup(UserModel user, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey) ?? '{}';
    final Map<String, dynamic> users = jsonDecode(raw);

    if (users.containsKey(user.email)) return false;

    users[user.email] = {
      ...user.toMap(),
      'password': password,
    };

    await prefs.setString(_usersKey, jsonEncode(users));
    await prefs.setString(_currentKey, jsonEncode(user.toMap()));
    return true;
  }

  static Future<UserModel?> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey) ?? '{}';
    final Map<String, dynamic> users = jsonDecode(raw);

    final u = users[email];
    if (u == null || u['password'] != password) return null;

    final user = UserModel.fromMap(Map<String, dynamic>.from(u));
    await prefs.setString(_currentKey, jsonEncode(user.toMap()));
    return user;
  }

  static Future<UserModel?> currentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_currentKey);
    if (raw == null) return null;
    return UserModel.fromMap(jsonDecode(raw));
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_currentKey);
  }

    static Future<bool> userExists(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey) ?? '{}';
    final Map<String, dynamic> users = jsonDecode(raw);
    return users.containsKey(email);
  }

    static Future<bool> userExists(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_usersKey) ?? '{}';
    final Map<String, dynamic> users = jsonDecode(raw);
    return users.containsKey(email);
  }
}
