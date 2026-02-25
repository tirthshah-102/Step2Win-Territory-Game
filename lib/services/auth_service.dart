import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';
import '../config/api_config.dart';

class AuthService {
  String? _token;
  UserModel? _currentUser;

  // Get current user
  UserModel? get currentUser => _currentUser;
  String? get token => _token;

  // Initialize - load token from storage
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _token = prefs.getString('auth_token');

    if (_token != null) {
      // Verify token and get user data
      await getMe();
    }
  }

  // Sign up with email and password
  Future<UserModel?> signUp({
    required String email,
    required String password,
    required String username,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('${ApiConfig.baseUrl}${ApiConfig.register}'),
            headers: ApiConfig.headers(),
            body: jsonEncode({
              'email': email,
              'password': password,
              'username': username,
            }),
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception(
                'Connection timeout. Please check:\n'
                '1. Backend server is running\n'
                '2. Using correct device type in api_config.dart\n'
                '3. Phone and computer on same WiFi (if physical device)',
              );
            },
          );

      if (response.statusCode == 201) {
        final data = jsonDecode(response.body);
        _token = data['token'];

        // Save token
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', _token!);

        // Parse user data
        final userData = data['user'];
        _currentUser = UserModel(
          id: userData['id'],
          username: userData['username'],
          email: userData['email'],
          points: userData['totalPoints'],
          totalDistance: userData['totalDistance'].toDouble(),
          level: userData['level'],
          createdAt: DateTime.now(),
        );

        return _currentUser;
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Sign up failed');
      }
    } catch (e) {
      print('Sign up error: $e');
      rethrow;
    }
  }

  // Sign in with email and password
  Future<UserModel?> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http
          .post(
            Uri.parse('${ApiConfig.baseUrl}${ApiConfig.login}'),
            headers: ApiConfig.headers(),
            body: jsonEncode({'email': email, 'password': password}),
          )
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () {
              throw Exception(
                'Connection timeout. Please check:\n'
                '1. Backend server is running\n'
                '2. Using correct device type in api_config.dart\n'
                '3. Phone and computer on same WiFi (if physical device)',
              );
            },
          );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _token = data['token'];

        // Save token
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('auth_token', _token!);

        // Parse user data
        final userData = data['user'];
        _currentUser = UserModel(
          id: userData['id'],
          username: userData['username'],
          email: userData['email'],
          points: userData['totalPoints'],
          totalDistance: userData['totalDistance'].toDouble(),
          level: userData['level'],
          createdAt: DateTime.now(),
        );

        return _currentUser;
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Login failed');
      }
    } catch (e) {
      print('Sign in error: $e');
      rethrow;
    }
  }

  // Get current user from API
  Future<UserModel?> getMe() async {
    if (_token == null) return null;

    try {
      final response = await http.get(
        Uri.parse('${ApiConfig.baseUrl}${ApiConfig.getMe}'),
        headers: ApiConfig.headers(token: _token),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final userData = data['user'];

        _currentUser = UserModel(
          id: userData['id'],
          username: userData['username'],
          email: userData['email'],
          points: userData['totalPoints'] ?? 0,
          totalDistance: (userData['totalDistance'] ?? 0).toDouble(),
          level: userData['level'] ?? 1,
          createdAt: DateTime.parse(
            userData['joinDate'] ?? DateTime.now().toIso8601String(),
          ),
        );

        return _currentUser;
      } else {
        // Token is invalid, clear it
        await signOut();
        return null;
      }
    } catch (e) {
      print('Get me error: $e');
      return null;
    }
  }

  // Sign out
  Future<void> signOut() async {
    _token = null;
    _currentUser = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }

  // Check if user is authenticated
  bool get isAuthenticated => _token != null && _currentUser != null;
}
