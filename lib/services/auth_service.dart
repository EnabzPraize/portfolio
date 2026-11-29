import '../models/user_model.dart';
import '../mock_data/mock_users.dart';

abstract class AuthService {
  Future<UserModel?> getCurrentUser();
  Future<UserModel> login({required String email, required String password});
  Future<UserModel> register({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  });
  Future<void> sendPasswordResetEmail(String email);
  Future<void> logout();
}

class MockAuthService implements AuthService {
  UserModel? _currentUser = MockUsers.defaultUser;

  @override
  Future<UserModel?> getCurrentUser() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _currentUser;
  }

  @override
  Future<UserModel> login({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 800));

    // Admin login shortcut
    if (email.toLowerCase().contains('admin')) {
      _currentUser = MockUsers.adminUser;
      return _currentUser!;
    }

    final matched = MockUsers.allMockUsers.firstWhere(
      (u) => u.email.toLowerCase() == email.trim().toLowerCase(),
      orElse: () => UserModel(
        id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
        fullName: email.split('@').first.toUpperCase(),
        email: email.trim(),
        phoneNumber: '+234 800 000 0000',
        isAdmin: false,
        createdAt: DateTime.now(),
      ),
    );

    _currentUser = matched;
    return _currentUser!;
  }

  @override
  Future<UserModel> register({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  }) async {
    await Future.delayed(const Duration(milliseconds: 900));
    final newUser = UserModel(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      fullName: fullName.trim(),
      email: email.trim(),
      phoneNumber: phoneNumber.trim(),
      isAdmin: false,
      createdAt: DateTime.now(),
    );
    _currentUser = newUser;
    return newUser;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    await Future.delayed(const Duration(milliseconds: 600));
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _currentUser = null;
  }
}
