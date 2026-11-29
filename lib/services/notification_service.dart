import '../models/notification_model.dart';
import '../mock_data/mock_notifications.dart';

abstract class NotificationService {
  Future<List<NotificationModel>> getNotifications();
  Future<void> markAsRead(String notificationId);
  Future<void> markAllAsRead();
  Future<void> addNotification(NotificationModel notification);
}

class MockNotificationService implements NotificationService {
  final List<NotificationModel> _notifications = MockNotifications.getInitialNotifications();

  @override
  Future<List<NotificationModel>> getNotifications() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.unmodifiable(_notifications);
  }

  @override
  Future<void> markAsRead(String notificationId) async {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
    }
  }

  @override
  Future<void> markAllAsRead() async {
    for (int i = 0; i < _notifications.length; i++) {
      _notifications[i] = _notifications[i].copyWith(isRead: true);
    }
  }

  @override
  Future<void> addNotification(NotificationModel notification) async {
    _notifications.insert(0, notification);
  }
}
