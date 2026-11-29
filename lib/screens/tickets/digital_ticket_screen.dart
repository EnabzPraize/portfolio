import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_text_styles.dart';
import '../../providers/booking_provider.dart';
import '../../utils/currency_formatter.dart';
import '../../utils/date_time_utils.dart';
import '../../widgets/booking/ticket_clipper.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/status_badge.dart';

class DigitalTicketScreen extends StatelessWidget {
  const DigitalTicketScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();
    final booking = bookingProvider.currentBooking;

    if (booking == null) {
      return const Scaffold(
        appBar: CustomAppBar(title: 'Digital Boarding Pass'),
        body: Center(child: Text('No ticket available')),
      );
    }

    final trip = booking.trip;

    return Scaffold(
      backgroundColor: AppColors.primary,
      appBar: CustomAppBar(
        title: 'Boarding Pass',
        backgroundColor: AppColors.primary,
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined, color: Colors.white),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Ticket link copied to clipboard!')),
              );
            },
            tooltip: 'Share Ticket',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            children: [
              // Ticket Shaped Card
              ClipPath(
                clipper: TicketClipper(punchRadius: 16, punchYPositionFraction: 0.68),
                child: Container(
                  color: AppColors.surface,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top Header: Branding & Type
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Center(
                                  child: Icon(Icons.directions_transit_filled_rounded, color: Colors.white, size: 20),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    trip.companyName,
                                    style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w800),
                                  ),
                                  Text(
                                    trip.vehicleName,
                                    style: AppTextStyles.caption.copyWith(fontSize: 10),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          StatusBadge.fromTransportType(trip.transportType),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Route Stops: Departure -> Arrival
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                trip.departureCity.toUpperCase(),
                                style: AppTextStyles.headlineSmall.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primary,
                                ),
                              ),
                              Text(
                                DateTimeUtils.formatTime(trip.departureTime),
                                style: AppTextStyles.titleSmall.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.secondary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              SizedBox(
                                width: 100,
                                child: Text(
                                  trip.departureTerminal,
                                  style: AppTextStyles.caption.copyWith(fontSize: 10),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),

                          Column(
                            children: [
                              Icon(
                                trip.isBus ? Icons.directions_bus_rounded : Icons.train_rounded,
                                color: AppColors.textSecondary,
                                size: 22,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                DateTimeUtils.formatDuration(trip.duration),
                                style: AppTextStyles.caption.copyWith(fontSize: 10, fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),

                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                trip.destinationCity.toUpperCase(),
                                style: AppTextStyles.headlineSmall.copyWith(
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.primary,
                                ),
                              ),
                              Text(
                                DateTimeUtils.formatTime(trip.arrivalTime),
                                style: AppTextStyles.titleSmall.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.secondary,
                                ),
                              ),
                              const SizedBox(height: 2),
                              SizedBox(
                                width: 100,
                                child: Text(
                                  trip.destinationTerminal,
                                  style: AppTextStyles.caption.copyWith(fontSize: 10),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.end,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(height: 24),

                      // Passenger & Seat Information Grid
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildDetailItem('PASSENGER(S)', booking.passengers.map((p) => p.fullName).join(', ')),
                                _buildDetailItem('SEAT NO.', booking.seatNumbers.join(', '), isHighlight: true),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildDetailItem('TRAVEL DATE', DateTimeUtils.formatShortDate(trip.departureTime)),
                                _buildDetailItem('VEHICLE / ID', trip.vehicleNumber),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                _buildDetailItem('BOOKING REF', booking.bookingReference),
                                _buildDetailItem('TOTAL FARE', CurrencyFormatter.format(booking.totalAmount)),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 36),

                      // Dashed perforation line
                      CustomPaint(
                        painter: DashedLinePainter(color: AppColors.border),
                        child: const SizedBox(width: double.infinity, height: 1),
                      ),

                      const SizedBox(height: 30),

                      // Bottom Section: QR Code & Validation
                      Center(
                        child: Column(
                          children: [
                            QrImageView(
                              data: booking.qrCodeData,
                              version: QrVersions.auto,
                              size: 150.0,
                              eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: AppColors.primary),
                              dataModuleStyle: const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: AppColors.primary),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              booking.bookingReference,
                              style: AppTextStyles.caption.copyWith(
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.5,
                                color: AppColors.textPrimary,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Please present this QR code to the boarding conductor.',
                              style: AppTextStyles.caption.copyWith(fontSize: 10),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Action Buttons
              Row(
                children: [
                  Expanded(
                    child: AppButton(
                      text: 'Save Ticket',
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Ticket saved to device storage.')),
                        );
                      },
                      variant: AppButtonVariant.success,
                      icon: Icons.download_rounded,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppButton(
                      text: 'Done',
                      onPressed: () => Navigator.of(context).pop(),
                      variant: AppButtonVariant.outline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailItem(String label, String value, {bool isHighlight = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.caption.copyWith(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w700,
            color: isHighlight ? AppColors.secondary : AppColors.textPrimary,
          ),
        ),
      ],
    );
  }
}
