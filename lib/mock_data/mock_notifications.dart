import '../models/notification_model.dart';

class MockNotifications {
  static List<NotificationModel> getInitialNotifications() {
    final now = DateTime.now();

    return [
      NotificationModel(
        id: 'notif_001',
        title: 'Booking Confirmed 🎉',
        message: 'Your trip from Abuja to Lagos (TRP-ABJ-89421) has been successfully confirmed. Boarding is at 6:00 AM.',
        type: NotificationType.bookingConfirmation,
        createdAt: now.subtract(const Duration(minutes: 45)),
        isRead: false,
        relatedBookingId: 'bkg_001',
      ),
      NotificationModel(
        id: 'notif_002',
        title: 'Payment Successful',
        message: 'We received your payment of ₦58,500.00 for booking reference TRP-ABJ-89421.',
        type: NotificationType.paymentConfirmation,
        createdAt: now.subtract(const Duration(minutes: 46)),
        isRead: false,
        relatedBookingId: 'bkg_001',
      ),
      NotificationModel(
        id: 'notif_003',
        title: 'Upcoming Trip Reminder ⏰',
        message: 'Reminder: Your train trip from Abuja to Kaduna departs tomorrow at 9:45 AM from Idu Railway Station.',
        type: NotificationType.upcomingTrip,
        createdAt: now.subtract(const Duration(hours: 4)),
        isRead: true,
        relatedBookingId: 'bkg_002',
      ),
      NotificationModel(
        id: 'notif_004',
        title: 'Special Weekend Discount 🏷️',
        message: 'Enjoy 15% discount on all Train bookings between Lagos and Ibadan this weekend! Use code RAIL15.',
        type: NotificationType.promotion,
        createdAt: now.subtract(const Duration(days: 2)),
        isRead: true,
      ),
      NotificationModel(
        id: 'notif_005',
        title: 'Trip Cancellation & Refund',
        message: 'Booking TRP-ENG-77301 was cancelled. Your refund of ₦22,000 has been initiated to your original payment method.',
        type: NotificationType.refund,
        createdAt: now.subtract(const Duration(days: 19)),
        isRead: true,
        relatedBookingId: 'bkg_004',
      ),
    ];
  }
}
