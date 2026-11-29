class AdminStatsModel {
  final int totalUsers;
  final int totalBookings;
  final int todayBookings;
  final double totalRevenue;
  final int activeTrips;
  final int cancelledBookings;

  const AdminStatsModel({
    required this.totalUsers,
    required this.totalBookings,
    required this.todayBookings,
    required this.totalRevenue,
    required this.activeTrips,
    required this.cancelledBookings,
  });

  Map<String, dynamic> toJson() {
    return {
      'totalUsers': totalUsers,
      'totalBookings': totalBookings,
      'todayBookings': todayBookings,
      'totalRevenue': totalRevenue,
      'activeTrips': activeTrips,
      'cancelledBookings': cancelledBookings,
    };
  }

  factory AdminStatsModel.fromJson(Map<String, dynamic> json) {
    return AdminStatsModel(
      totalUsers: json['totalUsers'] as int,
      totalBookings: json['totalBookings'] as int,
      todayBookings: json['todayBookings'] as int,
      totalRevenue: (json['totalRevenue'] as num).toDouble(),
      activeTrips: json['activeTrips'] as int,
      cancelledBookings: json['cancelledBookings'] as int,
    );
  }
}
