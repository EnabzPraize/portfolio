import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../providers/booking_provider.dart';
import '../../utils/currency_formatter.dart';
import '../../utils/date_time_utils.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/status_badge.dart';

class AdminBookingsScreen extends StatefulWidget {
  const AdminBookingsScreen({super.key});

  @override
  State<AdminBookingsScreen> createState() => _AdminBookingsScreenState();
}

class _AdminBookingsScreenState extends State<AdminBookingsScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    context.read<BookingProvider>().loadAllBookings();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bookingProvider = context.watch<BookingProvider>();
    final allBookings = bookingProvider.allBookings.isNotEmpty
        ? bookingProvider.allBookings
        : bookingProvider.userBookings;

    final filtered = allBookings.where((b) {
      if (_searchQuery.isEmpty) return true;
      final q = _searchQuery.toLowerCase();
      final matchRef = b.bookingReference.toLowerCase().contains(q);
      final matchUser = b.userEmail.toLowerCase().contains(q) ||
          b.passengers.any((p) => p.fullName.toLowerCase().contains(q));
      final matchRoute = b.trip.departureCity.toLowerCase().contains(q) ||
          b.trip.destinationCity.toLowerCase().contains(q);
      return matchRef || matchUser || matchRoute;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(title: 'Booking Records'),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding, vertical: 12),
          child: Column(
            children: [
              // Search input
              TextField(
                controller: _searchController,
                onChanged: (val) => setState(() => _searchQuery = val),
                decoration: InputDecoration(
                  hintText: 'Search reference, customer or route...',
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                ),
              ),
              const SizedBox(height: 16),

              Expanded(
                child: filtered.isEmpty
                    ? const Center(child: Text('No matching bookings found.'))
                    : ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final booking = filtered[index];
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            padding: AppDimensions.cardPadding,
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
                                    Text(
                                      booking.bookingReference,
                                      style: AppTextStyles.titleMedium.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    StatusBadge.fromBookingStatus(booking.status),
                                  ],
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  '${booking.trip.departureCity} → ${booking.trip.destinationCity} (${booking.trip.companyName})',
                                  style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Customer: ${booking.passengers.isNotEmpty ? booking.passengers.first.fullName : booking.userEmail}',
                                  style: AppTextStyles.bodySmall,
                                ),
                                Text(
                                  'Seats: ${booking.seatNumbers.join(", ")} • Booked: ${DateTimeUtils.formatShortDate(booking.bookingDate)}',
                                  style: AppTextStyles.caption,
                                ),
                                const Divider(height: 18),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      CurrencyFormatter.format(booking.totalAmount),
                                      style: AppTextStyles.titleSmall.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        TextButton(
                                          onPressed: () {
                                            bookingProvider.setCurrentBooking(booking);
                                            Navigator.of(context).pushNamed(AppRoutes.bookingDetails);
                                          },
                                          child: const Text('View Details'),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.qr_code_rounded, size: 20, color: AppColors.secondary),
                                          onPressed: () {
                                            bookingProvider.setCurrentBooking(booking);
                                            Navigator.of(context).pushNamed(AppRoutes.digitalTicket);
                                          },
                                          tooltip: 'View QR Ticket',
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
