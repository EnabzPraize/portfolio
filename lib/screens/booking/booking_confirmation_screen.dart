import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../providers/booking_provider.dart';
import '../../utils/currency_formatter.dart';
import '../../utils/date_time_utils.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/status_badge.dart';

class BookingConfirmationScreen extends StatelessWidget {
  const BookingConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();
    final booking = bookingProvider.currentBooking;

    if (booking == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Confirmation')),
        body: Center(
          child: AppButton(
            text: 'Return Home',
            onPressed: () => Navigator.of(context).pushNamedAndRemoveUntil(
              AppRoutes.mainNavigation,
              (r) => false,
            ),
            width: 200,
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding, vertical: 24),
          child: Column(
            children: [
              // Success Animation/Check Badge
              Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                  color: AppColors.successLight,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: Icon(Icons.check_circle_rounded, size: 48, color: AppColors.success),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Booking Confirmed! 🎉',
                style: AppTextStyles.displayMedium.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                'Your ticket has been generated and confirmed. A confirmation was sent to ${booking.userEmail}.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Digital Confirmation Card
              Container(
                padding: AppDimensions.cardPaddingLarge,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppDimensions.cardBorderRadius,
                  border: Border.all(color: AppColors.border, width: 1.2),
                  boxShadow: AppColors.cardShadow,
                ),
                child: Column(
                  children: [
                    // Reference Code Banner
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Booking Reference', style: AppTextStyles.caption.copyWith(fontSize: 10)),
                              Text(
                                booking.bookingReference,
                                style: AppTextStyles.titleMedium.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                          StatusBadge.fromPaymentStatus(booking.paymentStatus),
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // QR Code
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: QrImageView(
                        data: booking.qrCodeData,
                        version: QrVersions.auto,
                        size: 140.0,
                        eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: AppColors.primary),
                        dataModuleStyle: const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: AppColors.primary),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text('Scan at boarding terminal', style: AppTextStyles.caption.copyWith(fontSize: 11)),

                    const Divider(height: 24),

                    // Booking Details Grid
                    _buildInfoRow('Transport Operator', booking.trip.companyName),
                    const SizedBox(height: 8),
                    _buildInfoRow('Route', '${booking.trip.departureCity} → ${booking.trip.destinationCity}'),
                    const SizedBox(height: 8),
                    _buildInfoRow(
                      'Departure Time',
                      '${DateTimeUtils.formatShortDate(booking.trip.departureTime)}, ${DateTimeUtils.formatTime(booking.trip.departureTime)}',
                    ),
                    const SizedBox(height: 8),
                    _buildInfoRow('Seat Number(s)', booking.seatNumbers.join(', ')),
                    const SizedBox(height: 8),
                    _buildInfoRow('Passenger(s)', booking.passengers.map((p) => p.fullName).join(', ')),
                    const SizedBox(height: 8),
                    _buildInfoRow('Amount Paid', CurrencyFormatter.format(booking.totalAmount), isBold: true),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Action Buttons
              AppButton(
                text: 'View Digital Ticket',
                onPressed: () {
                  Navigator.of(context).pushNamed(AppRoutes.digitalTicket);
                },
                variant: AppButtonVariant.primary,
                icon: Icons.qr_code_2_rounded,
              ),
              const SizedBox(height: 12),
              AppButton(
                text: 'Back to Home',
                onPressed: () {
                  Navigator.of(context).pushNamedAndRemoveUntil(
                    AppRoutes.mainNavigation,
                    (r) => false,
                  );
                },
                variant: AppButtonVariant.outline,
                icon: Icons.home_rounded,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary)),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            style: AppTextStyles.bodyMedium.copyWith(
              fontWeight: isBold ? FontWeight.w800 : FontWeight.w600,
              color: isBold ? AppColors.primary : AppColors.textPrimary,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
