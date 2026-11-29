import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../providers/booking_provider.dart';
import '../../providers/trip_provider.dart';
import '../../utils/currency_formatter.dart';
import '../../utils/date_time_utils.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/status_badge.dart';

class BookingDetailsScreen extends StatelessWidget {
  const BookingDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();
    final booking = bookingProvider.currentBooking;

    if (booking == null) {
      return const Scaffold(
        appBar: CustomAppBar(title: 'Booking Details'),
        body: Center(child: Text('Booking not found')),
      );
    }

    final trip = booking.trip;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Booking Details',
        actions: [
          IconButton(
            icon: const Icon(Icons.qr_code_rounded, color: AppColors.primary),
            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.digitalTicket),
            tooltip: 'View Ticket',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.screenPadding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Status Banner
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppDimensions.cardBorderRadius,
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppColors.cardShadow,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Reference Code', style: AppTextStyles.caption.copyWith(fontSize: 10)),
                        Text(
                          booking.bookingReference,
                          style: AppTextStyles.titleLarge.copyWith(
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ],
                    ),
                    StatusBadge.fromBookingStatus(booking.status),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Journey Overview Card
              Container(
                padding: AppDimensions.cardPaddingLarge,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppDimensions.cardBorderRadius,
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppColors.cardShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Trip Itinerary', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                        StatusBadge.fromTransportType(trip.transportType),
                      ],
                    ),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Operator', style: AppTextStyles.bodySmall),
                        Text(trip.companyName, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w700)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Departure Stop', style: AppTextStyles.bodySmall),
                        Text('${trip.departureCity} (${trip.departureTerminal.split(",").first})', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Arrival Stop', style: AppTextStyles.bodySmall),
                        Text('${trip.destinationCity} (${trip.destinationTerminal.split(",").first})', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Departure Time', style: AppTextStyles.bodySmall),
                        Text(
                          '${DateTimeUtils.formatShortDate(trip.departureTime)}, ${DateTimeUtils.formatTime(trip.departureTime)}',
                          style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Passengers & Seats Card
              Container(
                padding: AppDimensions.cardPaddingLarge,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppDimensions.cardBorderRadius,
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppColors.cardShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Passengers & Seats', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                    const Divider(height: 20),
                    ...booking.passengers.map((p) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(p.fullName, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                                Text(p.phoneNumber, style: AppTextStyles.caption.copyWith(fontSize: 11)),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppColors.secondaryLight.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: AppColors.secondary),
                              ),
                              child: Text(
                                'Seat ${p.seatNumber}',
                                style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w700, color: AppColors.secondaryDark),
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Payment & Fare Breakdown
              Container(
                padding: AppDimensions.cardPaddingLarge,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: AppDimensions.cardBorderRadius,
                  border: Border.all(color: AppColors.border),
                  boxShadow: AppColors.cardShadow,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Payment Details', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                        StatusBadge.fromPaymentStatus(booking.paymentStatus),
                      ],
                    ),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Payment Method', style: AppTextStyles.bodySmall),
                        Text(booking.paymentMethod, style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Ticket Base Fare', style: AppTextStyles.bodySmall),
                        Text(CurrencyFormatter.format(booking.ticketPrice), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Service Fee', style: AppTextStyles.bodySmall),
                        Text(CurrencyFormatter.format(booking.serviceFee), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                      ],
                    ),
                    const Divider(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total Amount Paid', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w800)),
                        Text(
                          CurrencyFormatter.format(booking.totalAmount),
                          style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w800, color: AppColors.primary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Mini QR Code Preview
              Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: QrImageView(
                    data: booking.qrCodeData,
                    version: QrVersions.auto,
                    size: 110.0,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Action Buttons
              AppButton(
                text: 'View Boarding Pass (Ticket)',
                onPressed: () => Navigator.of(context).pushNamed(AppRoutes.digitalTicket),
                variant: AppButtonVariant.primary,
                icon: Icons.qr_code_2_rounded,
              ),

              if (booking.isUpcoming) ...[
                const SizedBox(height: 12),
                AppButton(
                  text: 'Cancel Reservation',
                  onPressed: () {
                    final tripProv = context.read<TripProvider>();
                    final nav = Navigator.of(context);

                    showDialog(
                      context: context,
                      builder: (dialogCtx) => AlertDialog(
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        title: const Text('Cancel Reservation?'),
                        content: const Text('Are you sure you want to cancel this booking and request a refund?'),
                        actions: [
                          TextButton(onPressed: () => Navigator.pop(dialogCtx), child: const Text('Keep')),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                            onPressed: () async {
                              Navigator.pop(dialogCtx);
                              await bookingProvider.cancelBooking(
                                booking.id,
                                tripProvider: tripProv,
                              );
                              nav.pop();
                            },
                            child: const Text('Confirm Cancel', style: TextStyle(color: Colors.white)),
                          ),
                        ],
                      ),
                    );
                  },
                  variant: AppButtonVariant.destructive,
                ),
              ],

              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
