import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../providers/booking_provider.dart';
import '../../providers/trip_provider.dart';
import '../../utils/date_time_utils.dart';
import '../../widgets/cards/trip_card.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/empty_state_view.dart';
import '../../widgets/common/skeleton_loader.dart';

class SearchResultsScreen extends StatelessWidget {
  const SearchResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tripProvider = context.watch<TripProvider>();
    final results = tripProvider.searchResults;

    final from = tripProvider.searchDeparture;
    final to = tripProvider.searchDestination;
    final date = tripProvider.searchDate;
    final passengers = tripProvider.searchPassengers;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBar(
        title: '$from → $to',
        subtitle: Text(
          '${date != null ? DateTimeUtils.formatShortDate(date) : "Any Date"} • $passengers Traveler${passengers > 1 ? "s" : ""}',
          style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary, fontSize: 11),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Result Count & Sort Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${results.length} Trips Available',
                    style: AppTextStyles.titleMedium.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  PopupMenuButton<TripSortOption>(
                    initialValue: tripProvider.sortOption,
                    onSelected: (sort) => tripProvider.setSortOption(sort),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.border),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.sort_rounded, size: 16, color: AppColors.primary),
                          const SizedBox(width: 4),
                          Text(
                            tripProvider.sortOption == TripSortOption.cheapest
                                ? 'Cheapest'
                                : (tripProvider.sortOption == TripSortOption.earliest
                                    ? 'Earliest'
                                    : 'Shortest'),
                            style: AppTextStyles.caption.copyWith(
                              fontWeight: FontWeight.w600,
                              color: AppColors.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: TripSortOption.cheapest,
                        child: Text('Cheapest First'),
                      ),
                      const PopupMenuItem(
                        value: TripSortOption.earliest,
                        child: Text('Earliest Departure'),
                      ),
                      const PopupMenuItem(
                        value: TripSortOption.shortest,
                        child: Text('Shortest Journey'),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Expanded(
                child: tripProvider.isLoading
                    ? ListView.builder(
                        itemCount: 3,
                        itemBuilder: (context, index) => const TripCardSkeleton(),
                      )
                    : results.isEmpty
                        ? EmptyStateView(
                            title: 'No Matching Trips',
                            message: 'No direct trips found between $from and $to on this date. You can explore all active routes.',
                            actionText: 'Browse All Trips',
                            onActionPressed: () {
                              tripProvider.searchTrips(departure: '', destination: '');
                            },
                          )
                        : ListView.builder(
                            itemCount: results.length,
                            itemBuilder: (context, index) {
                              final trip = results[index];
                              return TripCard(
                                trip: trip,
                                onTap: () {
                                  tripProvider.selectTrip(trip);
                                  Navigator.of(context).pushNamed(AppRoutes.tripDetails);
                                },
                                onSelect: () {
                                  tripProvider.selectTrip(trip);
                                  context.read<BookingProvider>().startBookingFlow(trip);
                                  Navigator.of(context).pushNamed(AppRoutes.seatSelection);
                                },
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
