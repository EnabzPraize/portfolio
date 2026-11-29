import '../models/admin_stats_model.dart';

class MockAdminStats {
  static AdminStatsModel getInitialStats() {
    return const AdminStatsModel(
      totalUsers: 1420,
      totalBookings: 3840,
      todayBookings: 47,
      totalRevenue: 84650000.0, // ₦84.65M
      activeTrips: 18,
      cancelledBookings: 112,
    );
  }
}
