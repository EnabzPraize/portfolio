import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/seat_model.dart';
import '../../providers/booking_provider.dart';
import '../../providers/trip_provider.dart';
import '../../utils/currency_formatter.dart';
import '../../widgets/booking/bus_seat_layout.dart';
import '../../widgets/booking/seat_legend.dart';
import '../../widgets/booking/train_seat_layout.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/custom_app_bar.dart';

class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({super.key});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  String _selectedCoach = 'Coach A';

  @override
  Widget build(BuildContext context) {
    final tripProvider = context.watch<TripProvider>();
    final bookingProvider = context.watch<BookingProvider>();
    final trip = tripProvider.selectedTrip;

    if (trip == null) {
      return const Scaffold(
        appBar: CustomAppBar(title: 'Seat Selection'),
        body: Center(child: Text('Trip not found')),
      );
    }

    final selectedSeats = bookingProvider.selectedSeats;
    final totalPrice = bookingProvider.totalTicketPrice;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Select Seats',
        subtitle: Text(
          '${trip.departureCity} → ${trip.destinationCity} (${trip.companyName})',
          style: AppTextStyles.caption.copyWith(fontSize: 11),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding, vertical: 12),
                child: Column(
                  children: [
                    // Legend
                    const SeatLegend(),
                    const SizedBox(height: 16),

                    // Train Coach Selector if train
                    if (trip.isTrain) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ChoiceChip(
                            label: const Text('Coach A (Standard)'),
                            selected: _selectedCoach == 'Coach A',
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: _selectedCoach == 'Coach A' ? Colors.white : AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) => setState(() => _selectedCoach = 'Coach A'),
                          ),
                          const SizedBox(width: 10),
                          ChoiceChip(
                            label: const Text('Coach B (First Class)'),
                            selected: _selectedCoach == 'Coach B',
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: _selectedCoach == 'Coach B' ? Colors.white : AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                            ),
                            onSelected: (_) => setState(() => _selectedCoach = 'Coach B'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                    ],

                    // Visual Seat Layout
                    if (trip.isBus)
                      BusSeatLayout(
                        seats: trip.seats,
                        selectedSeats: selectedSeats,
                        onSeatTapped: (SeatModel seat) {
                          bookingProvider.toggleSeat(seat);
                        },
                      )
                    else
                      TrainSeatLayout(
                        seats: trip.seats,
                        selectedSeats: selectedSeats,
                        coachName: '$_selectedCoach (${trip.vehicleName})',
                        onSeatTapped: (SeatModel seat) {
                          bookingProvider.toggleSeat(seat);
                        },
                      ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            // Bottom Sticky Bar showing Selected Seats and Total
            Container(
              padding: const EdgeInsets.all(AppDimensions.screenPadding),
              decoration: BoxDecoration(
                color: AppColors.surface,
                border: const Border(top: BorderSide(color: AppColors.border)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    offset: const Offset(0, -4),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Selected seats pill list
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text('Seats: ', style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600)),
                          if (selectedSeats.isEmpty)
                            Text('None chosen', style: AppTextStyles.bodySmall.copyWith(color: AppColors.textMuted))
                          else
                            Wrap(
                              spacing: 6,
                              children: selectedSeats.map((s) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: AppColors.secondaryLight.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: AppColors.secondary),
                                  ),
                                  child: Text(
                                    s.seatNumber,
                                    style: AppTextStyles.caption.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.secondaryDark,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                        ],
                      ),
                      Text(
                        CurrencyFormatter.format(totalPrice),
                        style: AppTextStyles.headlineSmall.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // Continue Button
                  AppButton(
                    text: selectedSeats.isEmpty
                        ? 'Select at least 1 seat'
                        : 'Continue to Passenger Details (${selectedSeats.length})',
                    onPressed: selectedSeats.isEmpty
                        ? null
                        : () {
                            Navigator.of(context).pushNamed(AppRoutes.passengerInfo);
                          },
                    variant: AppButtonVariant.primary,
                    icon: Icons.person_add_alt_1_rounded,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
