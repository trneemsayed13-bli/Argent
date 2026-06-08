import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repositories/user_repository.dart';
import '../data/models/user_entity.dart';

class UserProvider extends ChangeNotifier {
  final UserRepository repository;
  UserEntity? _currentUser;
  bool _isLoading = false;
  String _error = '';

  UserProvider(this.repository);

  UserEntity? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String get error => _error;
  bool get isLoggedIn => _currentUser != null;

  // ✅ دالة لتحميل المستخدم المحفوظ
  Future<void> loadSavedUser() async {
    final prefs = await SharedPreferences.getInstance();
    final email = prefs.getString('user_email');
    final password = prefs.getString('user_password');

    if (email != null && password != null) {
      try {
        final user = await repository.login(email, password);
        if (user != null) {
          _currentUser = user;
          notifyListeners();
        }
      } catch (e) {
        print('Error loading saved user: $e');
      }
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final user = await repository.login(email, password);
      if (user != null) {
        _currentUser = user;

        // ✅ حفظ بيانات الدخول
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('user_email', email);
        await prefs.setString('user_password', password);
        await prefs.setBool('is_logged_in', true);

        _isLoading = false;
        notifyListeners();
        return true;
      }
      _error = 'Invalid email or password';
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_email');
    await prefs.remove('user_password');
    await prefs.setBool('is_logged_in', false);
    notifyListeners();
  }

  Future<bool> register(UserEntity user) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      final id = await repository.registerUser(user);
      if (id > 0) {
        _currentUser = user;
        _isLoading = false;
        notifyListeners();
        return true;
      }
      _error = 'Registration failed';
      _isLoading = false;
      notifyListeners();
      return false;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> updateProfile(UserEntity user) async {
    try {
      await repository.updateUser(user);
      _currentUser = user;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }
}