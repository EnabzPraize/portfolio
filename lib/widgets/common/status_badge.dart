import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/booking_model.dart';
import '../../models/trip_model.dart';

class StatusBadge extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color textColor;
  final IconData? icon;

  const StatusBadge({
    super.key,
    required this.text,
    required this.backgroundColor,
    required this.textColor,
    this.icon,
  });

  factory StatusBadge.fromTransportType(TransportType type) {
    if (type == TransportType.bus) {
      return const StatusBadge(
        text: 'Bus',
        backgroundColor: Color(0xFFE0F2FE),
        textColor: Color(0xFF0369A1),
        icon: Icons.directions_bus_rounded,
      );
    } else {
      return const StatusBadge(
        text: 'Train',
        backgroundColor: Color(0xFFFEF3C7),
        textColor: Color(0xFFB45309),
        icon: Icons.train_rounded,
      );
    }
  }

  factory StatusBadge.fromBookingStatus(BookingStatus status) {
    switch (status) {
      case BookingStatus.upcoming:
        return const StatusBadge(
          text: 'Upcoming',
          backgroundColor: Color(0xFFDCFCE7),
          textColor: AppColors.success,
          icon: Icons.access_time_rounded,
        );
      case BookingStatus.completed:
        return const StatusBadge(
          text: 'Completed',
          backgroundColor: Color(0xFFF1F5F9),
          textColor: AppColors.textSecondary,
          icon: Icons.check_circle_outline_rounded,
        );
      case BookingStatus.cancelled:
        return const StatusBadge(
          text: 'Cancelled',
          backgroundColor: AppColors.errorLight,
          textColor: AppColors.error,
          icon: Icons.cancel_outlined,
        );
    }
  }

  factory StatusBadge.fromPaymentStatus(PaymentStatus status) {
    switch (status) {
      case PaymentStatus.paid:
        return const StatusBadge(
          text: 'Paid',
          backgroundColor: AppColors.successLight,
          textColor: AppColors.success,
          icon: Icons.check_circle_rounded,
        );
      case PaymentStatus.pending:
        return const StatusBadge(
          text: 'Pending',
          backgroundColor: AppColors.warningLight,
          textColor: AppColors.warning,
          icon: Icons.hourglass_top_rounded,
        );
      case PaymentStatus.failed:
        return const StatusBadge(
          text: 'Failed',
          backgroundColor: AppColors.errorLight,
          textColor: AppColors.error,
          icon: Icons.error_outline_rounded,
        );
      case PaymentStatus.refunded:
        return const StatusBadge(
          text: 'Refunded',
          backgroundColor: Color(0xFFE2E8F0),
          textColor: AppColors.textSecondary,
          icon: Icons.replay_rounded,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 13, color: textColor),
            const SizedBox(width: 4),
          ],
          Text(
            text,
            style: AppTextStyles.labelSmall.copyWith(
              color: textColor,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
