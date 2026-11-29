import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../services/user_service.dart';
import '../mock_data/mock_users.dart';

class UserProvider extends ChangeNotifier {
  final UserService _userService;

  UserModel _user = MockUsers.defaultUser;
  List<UserModel> _allUsers = [];
  bool _isLoading = false;
  String? _errorMessage;

  UserProvider({UserService? userService})
      : _userService = userService ?? MockUserService() {
    loadUserProfile('usr_001');
  }

  UserModel get user => _user;
  List<UserModel> get allUsers => _allUsers;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadUserProfile(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _user = await _userService.getUserProfile(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Could not load profile.';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> updateProfile({
    required String fullName,
    required String phoneNumber,
    String? email,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updated = _user.copyWith(
        fullName: fullName.trim(),
        phoneNumber: phoneNumber.trim(),
        email: email?.trim(),
      );
      _user = await _userService.updateUserProfile(updated);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to update profile.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> loadAllUsers() async {
    _isLoading = true;
    notifyListeners();

    try {
      _allUsers = await _userService.getAllUsers();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Could not load user list.';
      _isLoading = false;
      notifyListeners();
    }
  }
}
