import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/local_storage_service.dart';

class AuthProvider with ChangeNotifier {
  final LocalStorageService _storageService = LocalStorageService();
  UserModel? _currentUser;
  bool _isLoading = false;

  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;

  // Initialize and check for existing user
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    _currentUser = await _storageService.getCurrentUser();

    _isLoading = false;
    notifyListeners();
  }

  // Login
  Future<bool> login({
    required String name,
    required String password,
    required UserRole role,
    String? unitCode,
  }) async {
    _isLoading = true;
    notifyListeners();

    // Simulate authentication delay
    await Future.delayed(const Duration(seconds: 1));

    // Simple validation (in real app, this would be server-side)
    if (name.isEmpty || password.isEmpty) {
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (role == UserRole.worker && (unitCode == null || unitCode.isEmpty)) {
      _isLoading = false;
      notifyListeners();
      return false;
    }

    // Create user
    _currentUser = UserModel(
      name: name,
      password: password,
      role: role,
      unitCode: unitCode,
    );

    // Save to local storage
    await _storageService.saveCurrentUser(_currentUser!);

    _isLoading = false;
    notifyListeners();
    return true;
  }

  // Logout
  Future<void> logout() async {
    _isLoading = true;
    notifyListeners();

    await _storageService.clearCurrentUser();
    _currentUser = null;

    _isLoading = false;
    notifyListeners();
  }

  // Update user
  Future<void> updateUser(UserModel user) async {
    _currentUser = user;
    await _storageService.saveCurrentUser(user);
    notifyListeners();
  }
}
