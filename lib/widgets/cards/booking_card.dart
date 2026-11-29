import 'package:flutter/material.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/booking_model.dart';
import '../../utils/currency_formatter.dart';
import '../../utils/date_time_utils.dart';
import '../common/app_button.dart';
import '../common/status_badge.dart';

class BookingCard extends StatelessWidget {
  final BookingModel booking;
  final VoidCallback onTap;
  final VoidCallback onViewTicket;
  final VoidCallback? onCancel;

  const BookingCard({
    super.key,
    required this.booking,
    required this.onTap,
    required this.onViewTicket,
    this.onCancel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: AppDimensions.cardBorderRadius,
        border: Border.all(color: AppColors.border, width: 1.2),
        boxShadow: AppColors.cardShadow,
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: AppDimensions.cardBorderRadius,
        child: InkWell(
          onTap: onTap,
          borderRadius: AppDimensions.cardBorderRadius,
          child: Padding(
            padding: AppDimensions.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top header: Reference & Status Badge
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.primary.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            booking.trip.isBus ? Icons.directions_bus_rounded : Icons.train_rounded,
                            size: 16,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              booking.bookingReference,
                              style: AppTextStyles.titleSmall.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            Text(
                              booking.trip.companyName,
                              style: AppTextStyles.caption.copyWith(fontSize: 11),
                            ),
                          ],
                        ),
                      ],
                    ),
                    StatusBadge.fromBookingStatus(booking.status),
                  ],
                ),

                const SizedBox(height: 16),

                // Route & Times
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${booking.trip.departureCity} → ${booking.trip.destinationCity}',
                            style: AppTextStyles.titleMedium.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.calendar_today_rounded, size: 13, color: AppColors.textSecondary),
                              const SizedBox(width: 4),
                              Text(
                                DateTimeUtils.formatShortDate(booking.trip.departureTime),
                                style: AppTextStyles.bodySmall,
                              ),
                              const SizedBox(width: 10),
                              Icon(Icons.access_time_rounded, size: 13, color: AppColors.textSecondary),
                              const SizedBox(width: 4),
                              Text(
                                DateTimeUtils.formatTime(booking.trip.departureTime),
                                style: AppTextStyles.bodySmall,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                // Seats & Total Price
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Seat${booking.seatNumbers.length > 1 ? 's' : ''}: ',
                            style: AppTextStyles.bodySmall.copyWith(fontWeight: FontWeight.w500),
                          ),
                          Text(
                            booking.seatNumbers.join(', '),
                            style: AppTextStyles.bodySmall.copyWith(
                              fontWeight: FontWeight.w700,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        CurrencyFormatter.format(booking.totalAmount),
                        style: AppTextStyles.titleMedium.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Action Buttons
                Row(
                  children: [
                    if (booking.isUpcoming) ...[
                      Expanded(
                        child: AppButton(
                          text: 'View Ticket',
                          onPressed: onViewTicket,
                          variant: AppButtonVariant.primary,
                          height: 40,
                          icon: Icons.qr_code_rounded,
                        ),
                      ),
                      if (onCancel != null) ...[
                        const SizedBox(width: 8),
                        AppButton(
                          text: 'Cancel',
                          onPressed: onCancel,
                          variant: AppButtonVariant.outline,
                          height: 40,
                          width: 80,
                        ),
                      ],
                    ] else ...[
                      Expanded(
                        child: AppButton(
                          text: 'View Ticket',
                          onPressed: onViewTicket,
                          variant: AppButtonVariant.outline,
                          height: 40,
                          icon: Icons.receipt_long_rounded,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: AppButton(
                          text: 'View Details',
                          onPressed: onTap,
                          variant: AppButtonVariant.secondary,
                          height: 40,
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
