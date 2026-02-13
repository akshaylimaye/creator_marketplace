import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/user_model.dart';
import '../services/api_service.dart';

class AuthProvider with ChangeNotifier {
  User? _user;
  bool _isLoading = false;
  String? _error;
  final _storage = const FlutterSecureStorage();

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  // Check if user is already logged in
  Future<bool> checkAuthStatus() async {
    try {
      final token = await _storage.read(key: 'auth_token');
      if (token != null && token.isNotEmpty) {
        // Try to get user data with token
        final response = await ApiService.getCurrentUser();
        if (response['success'] == true) {
          _user = User.fromJson(response['user']);
          notifyListeners();
          return true;
        }
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Login method
  // Login method
Future<bool> login(String email, String password) async {
  _isLoading = true;
  _error = null;
  notifyListeners();

  try {
    print('🔵 Attempting login for: $email'); // DEBUG
    final response = await ApiService.login(email, password);
    
    print('🔵 Login response: $response'); // DEBUG
    
    if (response['success'] == true) {
      final userData = response['user'];
      final token = response['token'];
      
      print('🔵 User data: $userData'); // DEBUG
      print('🔵 Token: $token'); // DEBUG
      
      _user = User.fromJson(userData);
      await _storage.write(key: 'auth_token', value: token);
      
      print('🟢 Login successful! User role: ${_user?.role}'); // DEBUG
      
      _isLoading = false;
      notifyListeners();
      return true;
    } else {
      print('🔴 Login failed: ${response['message']}'); // DEBUG
      _error = response['message'] ?? 'Login failed';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  } catch (e) {
    print('🔴 Login error: $e'); // DEBUG
    _error = e.toString();
    _isLoading = false;
    notifyListeners();
    return false;
  }
}

  // Register method
  Future<bool> register(Map<String, dynamic> userData) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await ApiService.register(userData);
      
      if (response['success'] == true) {
        final userResponse = response['user'];
        final token = response['token'];
        
        _user = User.fromJson(userResponse);
        await _storage.write(key: 'auth_token', value: token);
        
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _error = response['message'] ?? 'Registration failed';
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    await _storage.delete(key: 'auth_token');
    _user = null;
    notifyListeners();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}