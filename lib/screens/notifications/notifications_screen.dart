import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/notification_model.dart';
import '../../providers/booking_provider.dart';
import '../../providers/notification_provider.dart';
import '../../utils/date_time_utils.dart';
import '../../widgets/common/empty_state_view.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  IconData _getIconForType(NotificationType type) {
    switch (type) {
      case NotificationType.bookingConfirmation:
        return Icons.confirmation_number_rounded;
      case NotificationType.paymentConfirmation:
        return Icons.check_circle_rounded;
      case NotificationType.upcomingTrip:
        return Icons.access_time_rounded;
      case NotificationType.tripChange:
        return Icons.info_rounded;
      case NotificationType.cancellation:
      case NotificationType.refund:
        return Icons.replay_rounded;
      case NotificationType.promotion:
        return Icons.local_offer_rounded;
    }
  }

  Color _getColorForType(NotificationType type) {
    switch (type) {
      case NotificationType.bookingConfirmation:
      case NotificationType.paymentConfirmation:
        return AppColors.secondary;
      case NotificationType.upcomingTrip:
        return AppColors.primary;
      case NotificationType.promotion:
        return AppColors.accent;
      case NotificationType.cancellation:
      case NotificationType.refund:
        return AppColors.error;
      case NotificationType.tripChange:
        return AppColors.info;
    }
  }

  @override
  Widget build(BuildContext context) {
    final notifProvider = context.watch<NotificationProvider>();
    final notifications = notifProvider.notifications;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'Notifications',
          style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w800),
        ),
        actions: [
          if (notifProvider.unreadCount > 0)
            TextButton(
              onPressed: () => notifProvider.markAllAsRead(),
              child: const Text('Mark all read', style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.w600)),
            ),
        ],
      ),
      body: SafeArea(
        child: notifications.isEmpty
            ? const EmptyStateView(
                title: 'No Notifications',
                message: 'You have no alerts or messages at this time. When you book a trip, updates will appear here.',
                icon: Icons.notifications_off_outlined,
              )
            : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding, vertical: 12),
                itemCount: notifications.length,
                itemBuilder: (context, index) {
                  final notif = notifications[index];
                  final color = _getColorForType(notif.type);
                  final icon = _getIconForType(notif.type);

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: notif.isRead ? AppColors.surface : AppColors.surfaceVariant.withValues(alpha: 0.7),
                      borderRadius: AppDimensions.cardBorderRadius,
                      border: Border.all(
                        color: notif.isRead ? AppColors.border : AppColors.secondary.withValues(alpha: 0.4),
                        width: notif.isRead ? 1 : 1.5,
                      ),
                      boxShadow: notif.isRead ? AppColors.cardShadow : AppColors.softShadow,
                    ),
                    child: Material(
                      color: Colors.transparent,
                      borderRadius: AppDimensions.cardBorderRadius,
                      child: InkWell(
                        borderRadius: AppDimensions.cardBorderRadius,
                        onTap: () {
                          notifProvider.markAsRead(notif.id);
                          if (notif.relatedBookingId != null) {
                            final bookingProvider = context.read<BookingProvider>();
                            final matched = bookingProvider.userBookings.where((b) => b.id == notif.relatedBookingId).firstOrNull;
                            if (matched != null) {
                              bookingProvider.setCurrentBooking(matched);
                              Navigator.of(context).pushNamed(AppRoutes.bookingDetails);
                            }
                          }
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 40,
                                height: 40,
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.12),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(icon, color: color, size: 22),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            notif.title,
                                            style: AppTextStyles.titleSmall.copyWith(
                                              fontWeight: notif.isRead ? FontWeight.w600 : FontWeight.w800,
                                              color: AppColors.textPrimary,
                                            ),
                                          ),
                                        ),
                                        if (!notif.isRead)
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: const BoxDecoration(
                                              color: AppColors.secondary,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      notif.message,
                                      style: AppTextStyles.bodySmall.copyWith(
                                        color: notif.isRead ? AppColors.textSecondary : AppColors.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      DateTimeUtils.formatTimeAgo(notif.createdAt),
                                      style: AppTextStyles.caption.copyWith(fontSize: 10),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
