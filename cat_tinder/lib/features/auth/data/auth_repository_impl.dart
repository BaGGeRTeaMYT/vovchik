import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../domain/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FlutterSecureStorage _secureStorage;
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyEmail = 'email';
  static const String _keyPassword = 'password';

  AuthRepositoryImpl(this._secureStorage);

  @override
  Future<bool> isLoggedIn() async {
    final value = await _secureStorage.read(key: _keyIsLoggedIn);
    return value == 'true';
  }

  @override
  Future<void> login(String email, String password) async {
    // Mock login logic
    // In a real app, you would validate against a server or local database
    // For this homework, we'll just simulate a successful login if credentials match stored ones or if it's a new user
    
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Simple validation
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password cannot be empty');
    }

    // Store login state
    await _secureStorage.write(key: _keyIsLoggedIn, value: 'true');
    await _secureStorage.write(key: _keyEmail, value: email);
  }

  @override
  Future<void> logout() async {
    await _secureStorage.delete(key: _keyIsLoggedIn);
  }

  @override
  Future<void> register(String email, String password) async {
    // Mock registration logic
    await Future.delayed(const Duration(seconds: 1));
    
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email and password cannot be empty');
    }

    // Store credentials securely
    await _secureStorage.write(key: _keyEmail, value: email);
    await _secureStorage.write(key: _keyPassword, value: password);
    
    // Automatically login after registration
    await _secureStorage.write(key: _keyIsLoggedIn, value: 'true');
  }
}