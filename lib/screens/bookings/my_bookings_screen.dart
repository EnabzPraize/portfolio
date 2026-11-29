import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/booking_model.dart';
import '../../providers/booking_provider.dart';
import '../../providers/trip_provider.dart';
import '../../widgets/cards/booking_card.dart';
import '../../widgets/common/empty_state_view.dart';

class MyBookingsScreen extends StatefulWidget {
  const MyBookingsScreen({super.key});

  @override
  State<MyBookingsScreen> createState() => _MyBookingsScreenState();
}

class _MyBookingsScreenState extends State<MyBookingsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _showCancelDialog(BookingModel booking) {
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final bookingProvider = context.read<BookingProvider>();
    final tripProvider = context.read<TripProvider>();

    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: Row(
            children: [
              const Icon(Icons.warning_amber_rounded, color: AppColors.error, size: 28),
              const SizedBox(width: 10),
              Text('Cancel Booking', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w800)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Are you sure you want to cancel this booking (${booking.bookingReference})?',
                style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Cancellation policy: Full refund of ₦${booking.ticketPrice.toInt()} will be credited to your original payment method within 2-3 business days. Seats (${booking.seatNumbers.join(", ")}) will be released immediately.',
                  style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary, height: 1.4),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogCtx),
              child: const Text('Keep Booking'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.error,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                Navigator.pop(dialogCtx);

                final success = await bookingProvider.cancelBooking(
                  booking.id,
                  reason: 'User requested cancellation in app',
                  tripProvider: tripProvider,
                );

                if (success) {
                  scaffoldMessenger.showSnackBar(
                    const SnackBar(
                      content: Text('Booking cancelled successfully and seats released.'),
                      backgroundColor: AppColors.primary,
                    ),
                  );
                }
              },
              child: const Text('Cancel Booking'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBookingsList(List<BookingModel> bookings, String emptyTitle, String emptyMessage, IconData emptyIcon) {
    if (bookings.isEmpty) {
      return EmptyStateView(
        title: emptyTitle,
        message: emptyMessage,
        icon: emptyIcon,
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppDimensions.screenPadding),
      itemCount: bookings.length,
      itemBuilder: (context, index) {
        final booking = bookings[index];
        return BookingCard(
          booking: booking,
          onTap: () {
            context.read<BookingProvider>().setCurrentBooking(booking);
            Navigator.of(context).pushNamed(AppRoutes.bookingDetails);
          },
          onViewTicket: () {
            context.read<BookingProvider>().setCurrentBooking(booking);
            Navigator.of(context).pushNamed(AppRoutes.digitalTicket);
          },
          onCancel: booking.isUpcoming ? () => _showCancelDialog(booking) : null,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          'My Bookings',
          style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w800),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.secondary,
          unselectedLabelColor: AppColors.textSecondary,
          indicatorColor: AppColors.secondary,
          indicatorWeight: 3,
          labelStyle: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w700),
          tabs: [
            Tab(text: 'Upcoming (${bookingProvider.upcomingBookings.length})'),
            Tab(text: 'Completed (${bookingProvider.completedBookings.length})'),
            Tab(text: 'Cancelled (${bookingProvider.cancelledBookings.length})'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildBookingsList(
            bookingProvider.upcomingBookings,
            'No Upcoming Bookings',
            'You don\'t have any active travel reservations right now. Book a bus or train trip from the home screen!',
            Icons.airplane_ticket_outlined,
          ),
          _buildBookingsList(
            bookingProvider.completedBookings,
            'No Completed Bookings',
            'Your previous completed trips will appear here.',
            Icons.history_rounded,
          ),
          _buildBookingsList(
            bookingProvider.cancelledBookings,
            'No Cancelled Bookings',
            'You have not cancelled any trips.',
            Icons.cancel_presentation_rounded,
          ),
        ],
      ),
    );
  }
}
