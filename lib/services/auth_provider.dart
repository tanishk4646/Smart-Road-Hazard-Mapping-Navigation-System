import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class AuthProvider extends ChangeNotifier {
  String? _token;
  String? _userId;
  Map<String, dynamic>? _user; // user info map (name, email, role etc.)
  bool _isAuthenticating = false;

  final String _apiBaseUrl = 'https://your-backend-url.com/api';

  String? get token => _token;
  String? get userId => _userId;
  Map<String, dynamic>? get user => _user;
  bool get isAuthenticated => _token != null && _userId != null;
  bool get isAuthenticating => _isAuthenticating;

  /// Load saved auth data on app start.
  Future<void> autoLogin() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString('auth_token');
    final savedUserId = prefs.getString('user_id');
    if (savedToken != null && savedUserId != null) {
      _token = savedToken;
      _userId = savedUserId;
      // Optionally load user info here or lazy-load on demand
      notifyListeners();
    }
  }

  /// Login with username and password
  /// Returns true if success else false
  Future<bool> login({
    required String email,
    required String password,
  }) async {
    final url = Uri.parse('$_apiBaseUrl/auth/login');
    _isAuthenticating = true;
    notifyListeners();

    try {
      final response = await http.post(url, body: {
        'email': email,
        'password': password,
      });

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _token = data['access_token'];
        _userId = data['user_id']?.toString();

        // Fetch user info after login
        await fetchUserProfile();

        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', _token!);
        await prefs.setString('user_id', _userId!);

        _isAuthenticating = false;
        notifyListeners();
        return true;
      } else {
        _isAuthenticating = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isAuthenticating = false;
      notifyListeners();
      rethrow;
    }
  }

  /// Fetch user profile info from backend (optional)
  Future<void> fetchUserProfile() async {
    if (_token == null || _userId == null) return;

    final url = Uri.parse('$_apiBaseUrl/users/$_userId');
    try {
      final response = await http.get(url, headers: {
        'Authorization': 'Bearer $_token',
        'Accept': 'application/json',
      });
      if (response.statusCode == 200) {
        _user = json.decode(response.body);
        notifyListeners();
      }
    } catch (e) {
      // Handle error as needed
    }
  }

  /// Logout user and clear stored data
  Future<void> logout() async {
    _token = null;
    _userId = null;
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_id');
    notifyListeners();
  }
}
