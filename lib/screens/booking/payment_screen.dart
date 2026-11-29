import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/notification_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/booking_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/payment_provider.dart';
import '../../providers/trip_provider.dart';
import '../../utils/currency_formatter.dart';
import '../../utils/date_time_utils.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/custom_app_bar.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  bool _simulateFailure = false;

  Future<void> _processPayment() async {
    final bookingProvider = context.read<BookingProvider>();
    final paymentProvider = context.read<PaymentProvider>();
    final tripProvider = context.read<TripProvider>();
    final authUser = context.read<AuthProvider>().currentUser;
    final notificationProvider = context.read<NotificationProvider>();

    final userEmail = authUser?.email ?? 'traveler@example.com';
    final userId = authUser?.id ?? 'usr_001';

    // Show simulated Flutterwave modal
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Consumer<PaymentProvider>(
              builder: (context, payment, child) {
                return AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  title: Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5A623).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Center(
                          child: Icon(Icons.payment_rounded, color: Color(0xFFF5A623), size: 22),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text('Flutterwave', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w800)),
                    ],
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (payment.isProcessing) ...[
                        const SizedBox(height: 16),
                        const CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(AppColors.secondary),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'Securing connection & processing...',
                          style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Amount: ${CurrencyFormatter.format(bookingProvider.grandTotal)}',
                          style: AppTextStyles.caption,
                        ),
                      ] else if (payment.state == PaymentState.failed) ...[
                        const Icon(Icons.error_outline_rounded, color: AppColors.error, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          'Payment Failed',
                          style: AppTextStyles.titleMedium.copyWith(color: AppColors.error, fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          payment.errorMessage ?? 'Payment was not approved.',
                          style: AppTextStyles.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ],
                  ),
                  actions: payment.isProcessing
                      ? []
                      : [
                          TextButton(
                            onPressed: () {
                              payment.resetPayment();
                              Navigator.pop(context);
                            },
                            child: const Text('Close'),
                          ),
                        ],
                );
              },
            );
          },
        );
      },
    );

    final success = await paymentProvider.processMockPayment(
      amount: bookingProvider.grandTotal,
      userEmail: userEmail,
      bookingReference: 'REF-${DateTime.now().millisecondsSinceEpoch}',
      simulateFailure: _simulateFailure,
    );

    if (!mounted) return;

    if (success) {
      // Create the booking in provider & occupy seats
      final newBooking = await bookingProvider.createNewBooking(
        userId: userId,
        userEmail: userEmail,
        paymentMethod: paymentProvider.selectedMethod,
        tripProvider: tripProvider,
      );

      if (newBooking != null) {
        // Send notification
        await notificationProvider.addNotification(
          NotificationModel(
            id: 'notif_${DateTime.now().millisecondsSinceEpoch}',
            title: 'Booking Confirmed 🎉',
            message: 'Your trip ${newBooking.trip.departureCity} to ${newBooking.trip.destinationCity} (Ref: ${newBooking.bookingReference}) is confirmed!',
            type: NotificationType.bookingConfirmation,
            createdAt: DateTime.now(),
            relatedBookingId: newBooking.id,
          ),
        );

        if (mounted) {
          Navigator.pop(context); // Close modal
          Navigator.of(context).pushReplacementNamed(AppRoutes.bookingConfirmation);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();
    final paymentProvider = context.watch<PaymentProvider>();
    final trip = bookingProvider.bookingTrip;
    final seats = bookingProvider.selectedSeats;
    final passengers = bookingProvider.passengers;

    if (trip == null || seats.isEmpty) {
      return const Scaffold(
        appBar: CustomAppBar(title: 'Payment Checkout'),
        body: Center(child: Text('No active checkout session')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Payment Checkout'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppDimensions.screenPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Booking Summary Card
                    Container(
                      padding: AppDimensions.cardPaddingLarge,
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: AppDimensions.cardBorderRadius,
                        border: Border.all(color: AppColors.border, width: 1.2),
                        boxShadow: AppColors.cardShadow,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Booking Review', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                              Text(trip.companyName, style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w600)),
                            ],
                          ),
                          const Divider(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Route', style: AppTextStyles.bodySmall),
                              Text('${trip.departureCity} → ${trip.destinationCity}', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w700)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Departure', style: AppTextStyles.bodySmall),
                              Text(
                                '${DateTimeUtils.formatShortDate(trip.departureTime)}, ${DateTimeUtils.formatTime(trip.departureTime)}',
                                style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Selected Seats', style: AppTextStyles.bodySmall),
                              Text(seats.map((s) => s.seatNumber).join(', '), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w700, color: AppColors.secondary)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Passengers (${passengers.length})', style: AppTextStyles.bodySmall),
                              Text(passengers.map((p) => p.fullName).join(', '), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600), overflow: TextOverflow.ellipsis),
                            ],
                          ),
                          const Divider(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Ticket Fare', style: AppTextStyles.bodyMedium),
                              Text(CurrencyFormatter.format(bookingProvider.totalTicketPrice), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Service Fee', style: AppTextStyles.bodyMedium),
                              Text(CurrencyFormatter.format(bookingProvider.serviceFee), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                            ],
                          ),
                          const Divider(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Total Due', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w800)),
                              Text(
                                CurrencyFormatter.format(bookingProvider.grandTotal),
                                style: AppTextStyles.titleLarge.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Payment Method Options
                    Text('Select Payment Channel', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 12),

                    _buildPaymentOption(
                      title: 'Flutterwave — Debit Card (Visa/Mastercard/Verve)',
                      subtitle: 'Instant confirmation with card payment',
                      icon: Icons.credit_card_rounded,
                      value: 'Flutterwave (Card)',
                      groupValue: paymentProvider.selectedMethod,
                      onChanged: (val) => paymentProvider.setSelectedMethod(val!),
                    ),
                    const SizedBox(height: 10),
                    _buildPaymentOption(
                      title: 'Flutterwave — Bank Transfer',
                      subtitle: 'Pay via virtual Nigerian bank account',
                      icon: Icons.account_balance_rounded,
                      value: 'Flutterwave (Bank Transfer)',
                      groupValue: paymentProvider.selectedMethod,
                      onChanged: (val) => paymentProvider.setSelectedMethod(val!),
                    ),
                    const SizedBox(height: 10),
                    _buildPaymentOption(
                      title: 'Flutterwave — USSD',
                      subtitle: 'Pay using *737#, *894#, *901#, etc.',
                      icon: Icons.dialpad_rounded,
                      value: 'Flutterwave (USSD)',
                      groupValue: paymentProvider.selectedMethod,
                      onChanged: (val) => paymentProvider.setSelectedMethod(val!),
                    ),

                    const SizedBox(height: 20),

                    // Developer Testing Simulation Toggle
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.warningLight.withValues(alpha: 0.4),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.warning.withValues(alpha: 0.4)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.bug_report_outlined, size: 18, color: AppColors.warning),
                              const SizedBox(width: 8),
                              Text('Simulate Failed Payment', style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w600)),
                            ],
                          ),
                          Switch(
                            value: _simulateFailure,
                            activeColor: AppColors.error,
                            onChanged: (val) => setState(() => _simulateFailure = val),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Pay Button
            Container(
              padding: const EdgeInsets.all(AppDimensions.screenPadding),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: const Border(top: BorderSide(color: AppColors.border)),
                boxShadow: AppColors.cardShadow,
              ),
              child: AppButton(
                text: 'Pay ${CurrencyFormatter.format(bookingProvider.grandTotal)}',
                onPressed: _processPayment,
                variant: AppButtonVariant.primary,
                icon: Icons.lock_rounded,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption({
    required String title,
    required String subtitle,
    required IconData icon,
    required String value,
    required String groupValue,
    required ValueChanged<String?> onChanged,
  }) {
    final isSelected = value == groupValue;
    return InkWell(
      onTap: () => onChanged(value),
      borderRadius: BorderRadius.circular(AppDimensions.radiusM),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimensions.radiusM),
          border: Border.all(
            color: isSelected ? AppColors.secondary : AppColors.border,
            width: isSelected ? 1.8 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? AppColors.secondary : AppColors.textSecondary, size: 24),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w700, fontSize: 13)),
                  Text(subtitle, style: AppTextStyles.caption.copyWith(fontSize: 11)),
                ],
              ),
            ),
            Radio<String>(
              value: value,
              groupValue: groupValue,
              activeColor: AppColors.secondary,
              onChanged: onChanged,
            ),
          ],
        ),
      ),
    );
  }
}
