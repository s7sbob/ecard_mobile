import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  UserModel? _user;
  UserModel? get user => _user;
  
  bool _isLoading = false;
  bool get isLoading => _isLoading;
  
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _loadUser();
  }

  Future<void> _loadUser() async {
    _isLoading = true;
    notifyListeners();

    try {
      final userData = await StorageService.getUser();
      if (userData != null) {
        _user = UserModel.fromJson(userData);
      }
    } catch (e) {
      debugPrint('Error loading user: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login(String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      // محاكاة API call
      await Future.delayed(const Duration(seconds: 2));
      
      // إنشاء مستخدم تجريبي
      final user = UserModel(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: 'أحمد محمد السعيد',
        email: email,
        phone: '+966501234567',
        subscription: 'free',
        role: 'user',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      _user = user;
      await StorageService.saveUser(user.toJson());
      await StorageService.saveAuthToken('mock_token_${user.id}');
    } catch (e) {
      throw Exception('فشل في تسجيل الدخول');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> register(String name, String email, String password) async {
    _isLoading = true;
    notifyListeners();

    try {
      // محاكاة API call
      await Future.delayed(const Duration(seconds: 2));
      
      final user = UserModel(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        name: name,
        email: email,
        subscription: 'free',
        role: 'user',
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      _user = user;
      await StorageService.saveUser(user.toJson());
      await StorageService.saveAuthToken('mock_token_${user.id}');
    } catch (e) {
      throw Exception('فشل في إنشاء الحساب');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    _user = null;
    await StorageService.removeUser();
    await StorageService.removeAuthToken();
    notifyListeners();
  }

  Future<void> updateUser(UserModel updatedUser) async {
    _user = updatedUser;
    await StorageService.saveUser(updatedUser.toJson());
    notifyListeners();
  }
}
