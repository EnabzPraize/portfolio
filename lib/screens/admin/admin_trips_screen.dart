import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/trip_model.dart';
import '../../providers/trip_provider.dart';
import '../../utils/currency_formatter.dart';
import '../../utils/date_time_utils.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/status_badge.dart';
import 'add_edit_trip_dialog.dart';

class AdminTripsScreen extends StatelessWidget {
  const AdminTripsScreen({super.key});

  void _showAddEditModal(BuildContext context, [TripModel? trip]) {
    showDialog(
      context: context,
      builder: (context) => AddEditTripDialog(existingTrip: trip),
    );
  }

  void _confirmDelete(BuildContext context, TripModel trip) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Trip?'),
        content: Text('Are you sure you want to delete ${trip.companyName} (${trip.departureCity} → ${trip.destinationCity})?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            onPressed: () async {
              Navigator.pop(context);
              await context.read<TripProvider>().deleteTrip(trip.id);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Trip deleted successfully.'), backgroundColor: AppColors.error),
                );
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tripProvider = context.watch<TripProvider>();
    final trips = tripProvider.trips;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: 'Manage Trips',
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline_rounded, color: AppColors.secondary, size: 26),
            onPressed: () => _showAddEditModal(context),
            tooltip: 'Add Trip',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Add Trip', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () => _showAddEditModal(context),
      ),
      body: SafeArea(
        child: trips.isEmpty
            ? const Center(child: Text('No trips available'))
            : ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding, vertical: 12),
                itemCount: trips.length,
                itemBuilder: (context, index) {
                  final trip = trips[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 14),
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
                            Row(
                              children: [
                                StatusBadge.fromTransportType(trip.transportType),
                                const SizedBox(width: 8),
                                Text(
                                  trip.companyName,
                                  style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit_outlined, color: AppColors.secondary, size: 20),
                                  onPressed: () => _showAddEditModal(context, trip),
                                  tooltip: 'Edit Trip',
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error, size: 20),
                                  onPressed: () => _confirmDelete(context, trip),
                                  tooltip: 'Delete Trip',
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${trip.departureCity} → ${trip.destinationCity}',
                          style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${DateTimeUtils.formatShortDate(trip.departureTime)} • ${DateTimeUtils.formatTime(trip.departureTime)} (${trip.vehicleNumber})',
                          style: AppTextStyles.bodySmall,
                        ),
                        const Divider(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${trip.availableSeatsCount} / ${trip.totalSeats} seats available',
                              style: AppTextStyles.caption.copyWith(fontWeight: FontWeight.w600),
                            ),
                            Text(
                              CurrencyFormatter.format(trip.basePrice),
                              style: AppTextStyles.titleMedium.copyWith(
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}
