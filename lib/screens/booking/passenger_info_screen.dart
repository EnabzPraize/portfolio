import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/passenger_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/booking_provider.dart';
import '../../utils/currency_formatter.dart';
import '../../utils/validators.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/app_text_field.dart';
import '../../widgets/common/custom_app_bar.dart';

class PassengerInfoScreen extends StatefulWidget {
  const PassengerInfoScreen({super.key});

  @override
  State<PassengerInfoScreen> createState() => _PassengerInfoScreenState();
}

class _PassengerInfoScreenState extends State<PassengerInfoScreen> {
  final _formKey = GlobalKey<FormState>();
  final List<TextEditingController> _nameControllers = [];
  final List<TextEditingController> _phoneControllers = [];
  final List<TextEditingController> _emailControllers = [];
  final List<TextEditingController> _idNumberControllers = [];
  final List<String> _idTypes = [];

  @override
  void initState() {
    super.initState();
    final bookingProvider = context.read<BookingProvider>();
    final authUser = context.read<AuthProvider>().currentUser;
    final seats = bookingProvider.selectedSeats;

    for (int i = 0; i < seats.length; i++) {
      if (i == 0 && authUser != null) {
        _nameControllers.add(TextEditingController(text: authUser.fullName));
        _phoneControllers.add(TextEditingController(text: authUser.phoneNumber));
        _emailControllers.add(TextEditingController(text: authUser.email));
      } else {
        _nameControllers.add(TextEditingController());
        _phoneControllers.add(TextEditingController());
        _emailControllers.add(TextEditingController());
      }
      _idNumberControllers.add(TextEditingController());
      _idTypes.add('National ID (NIN)');
    }
  }

  @override
  void dispose() {
    for (final c in _nameControllers) {
      c.dispose();
    }
    for (final c in _phoneControllers) {
      c.dispose();
    }
    for (final c in _emailControllers) {
      c.dispose();
    }
    for (final c in _idNumberControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _proceedToPayment() {
    if (_formKey.currentState!.validate()) {
      final bookingProvider = context.read<BookingProvider>();
      final seats = bookingProvider.selectedSeats;

      final List<PassengerModel> passengers = [];
      for (int i = 0; i < seats.length; i++) {
        passengers.add(
          PassengerModel(
            fullName: _nameControllers[i].text.trim(),
            phoneNumber: _phoneControllers[i].text.trim(),
            email: _emailControllers[i].text.trim(),
            seatNumber: seats[i].seatNumber,
            idType: _idTypes[i],
            idNumber: _idNumberControllers[i].text.trim().isNotEmpty
                ? _idNumberControllers[i].text.trim()
                : null,
          ),
        );
      }

      bookingProvider.setPassengers(passengers);
      Navigator.of(context).pushNamed(AppRoutes.payment);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();
    final seats = bookingProvider.selectedSeats;
    final trip = bookingProvider.bookingTrip;

    if (trip == null || seats.isEmpty) {
      return const Scaffold(
        appBar: CustomAppBar(title: 'Passenger Details'),
        body: Center(child: Text('No active booking')),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Passenger Information'),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppDimensions.screenPadding),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Trip Brief Card
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: AppDimensions.cardBorderRadius,
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.confirmation_number_rounded, color: AppColors.secondary, size: 24),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${trip.departureCity} → ${trip.destinationCity}',
                                    style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w700),
                                  ),
                                  Text(
                                    '${trip.companyName} • Seats: ${seats.map((s) => s.seatNumber).join(", ")}',
                                    style: AppTextStyles.caption,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 20),

                      // Passenger Forms
                      ...List.generate(seats.length, (index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 20),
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
                                  Text(
                                    'Passenger ${index + 1}',
                                    style: AppTextStyles.titleMedium.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.textPrimary,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: AppColors.secondaryLight.withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(color: AppColors.secondary),
                                    ),
                                    child: Text(
                                      'Seat ${seats[index].seatNumber}',
                                      style: AppTextStyles.caption.copyWith(
                                        color: AppColors.secondaryDark,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              AppTextField(
                                label: 'Full Name *',
                                hintText: 'e.g. Chukwuemeka Eze',
                                controller: _nameControllers[index],
                                prefixIcon: const Icon(Icons.person_outline, size: 20, color: AppColors.textSecondary),
                                validator: (v) => Validators.validateRequired(v, 'Passenger ${index + 1} Name'),
                              ),
                              const SizedBox(height: 14),
                              AppTextField(
                                label: 'Phone Number *',
                                hintText: 'e.g. 0803 123 4567',
                                controller: _phoneControllers[index],
                                keyboardType: TextInputType.phone,
                                prefixIcon: const Icon(Icons.phone_outlined, size: 20, color: AppColors.textSecondary),
                                validator: Validators.validatePhone,
                              ),
                              const SizedBox(height: 14),
                              AppTextField(
                                label: 'Email Address *',
                                hintText: 'e.g. traveler@example.com',
                                controller: _emailControllers[index],
                                keyboardType: TextInputType.emailAddress,
                                prefixIcon: const Icon(Icons.mail_outline, size: 20, color: AppColors.textSecondary),
                                validator: Validators.validateEmail,
                              ),
                              const SizedBox(height: 14),
                              AppTextField(
                                label: 'ID Number (Optional)',
                                hintText: 'NIN, Driver License, or Passport',
                                controller: _idNumberControllers[index],
                                prefixIcon: const Icon(Icons.badge_outlined, size: 20, color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                        );
                      }),

                      // Fare Breakdown Summary
                      Container(
                        padding: AppDimensions.cardPadding,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: AppDimensions.cardBorderRadius,
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Price Summary',
                              style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Base Ticket Fare (${seats.length}x)', style: AppTextStyles.bodyMedium),
                                Text(CurrencyFormatter.format(bookingProvider.totalTicketPrice), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Service & Terminal Fee', style: AppTextStyles.bodyMedium),
                                Text(CurrencyFormatter.format(bookingProvider.serviceFee), style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                              ],
                            ),
                            const Divider(height: 20),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('Total Amount', style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                                Text(
                                  CurrencyFormatter.format(bookingProvider.grandTotal),
                                  style: AppTextStyles.titleLarge.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.primary,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),

            // Bottom Continue to Payment Button
            Container(
              padding: const EdgeInsets.all(AppDimensions.screenPadding),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: const Border(top: BorderSide(color: AppColors.border)),
                boxShadow: AppColors.cardShadow,
              ),
              child: AppButton(
                text: 'Continue to Payment (${CurrencyFormatter.format(bookingProvider.grandTotal)})',
                onPressed: _proceedToPayment,
                variant: AppButtonVariant.primary,
                icon: Icons.lock_outline_rounded,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
