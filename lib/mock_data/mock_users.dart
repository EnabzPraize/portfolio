import '../models/user_model.dart';

class MockUsers {
  static final UserModel defaultUser = UserModel(
    id: 'usr_001',
    fullName: 'Emeka Okonkwo',
    email: 'emeka.okonkwo@example.com',
    phoneNumber: '+234 803 123 4567',
    profilePhotoUrl: 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150',
    isAdmin: false,
    createdAt: DateTime(2026, 1, 15),
  );

  static final UserModel adminUser = UserModel(
    id: 'usr_admin_001',
    fullName: 'Admin Chinedu',
    email: 'admin@transportapp.ng',
    phoneNumber: '+234 802 987 6543',
    profilePhotoUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150',
    isAdmin: true,
    createdAt: DateTime(2025, 11, 1),
  );

  static final List<UserModel> allMockUsers = [
    defaultUser,
    adminUser,
    UserModel(
      id: 'usr_002',
      fullName: 'Amina Bello',
      email: 'amina.bello@example.com',
      phoneNumber: '+234 814 555 8899',
      isAdmin: false,
      createdAt: DateTime(2026, 2, 10),
    ),
    UserModel(
      id: 'usr_003',
      fullName: 'Babatunde Adeleke',
      email: 'babatunde.a@example.com',
      phoneNumber: '+234 809 777 2233',
      isAdmin: false,
      createdAt: DateTime(2026, 3, 5),
    ),
    UserModel(
      id: 'usr_004',
      fullName: 'Fatima Aliyu',
      email: 'fatima.aliyu@example.com',
      phoneNumber: '+234 812 444 1122',
      isAdmin: false,
      createdAt: DateTime(2026, 3, 18),
    ),
  ];
}
