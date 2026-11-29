import '../models/user_model.dart';
import '../mock_data/mock_users.dart';

abstract class UserService {
  Future<UserModel> getUserProfile(String userId);
  Future<UserModel> updateUserProfile(UserModel user);
  Future<List<UserModel>> getAllUsers();
}

class MockUserService implements UserService {
  final List<UserModel> _users = List.from(MockUsers.allMockUsers);

  @override
  Future<UserModel> getUserProfile(String userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _users.firstWhere(
      (u) => u.id == userId,
      orElse: () => MockUsers.defaultUser,
    );
  }

  @override
  Future<UserModel> updateUserProfile(UserModel user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _users.indexWhere((u) => u.id == user.id);
    if (index != -1) {
      _users[index] = user;
      return user;
    }
    _users.add(user);
    return user;
  }

  @override
  Future<List<UserModel>> getAllUsers() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_users);
  }
}
