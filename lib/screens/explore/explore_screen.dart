import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../models/trip_model.dart';
import '../../providers/booking_provider.dart';
import '../../providers/trip_provider.dart';
import '../../widgets/cards/trip_card.dart';
import '../../widgets/common/empty_state_view.dart';
import '../../widgets/common/skeleton_loader.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  TransportType? _selectedType;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterModal() {
    final tripProvider = context.read<TripProvider>();
    double currentMaxPrice = tripProvider.filter.maxPrice ?? 35000.0;
    String? selectedTime = tripProvider.filter.timeOfDay;
    TransportType? selectedType = tripProvider.filter.transportType;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: AppDimensions.sheetBorderRadius),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Filter Trips', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700)),
                        TextButton(
                          onPressed: () {
                            tripProvider.setFilter(const TripFilter());
                            Navigator.pop(context);
                          },
                          child: const Text('Reset', style: TextStyle(color: AppColors.error)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Transport Type
                    Text('Transport Type', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ChoiceChip(
                          label: const Text('All'),
                          selected: selectedType == null,
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(color: selectedType == null ? Colors.white : AppColors.textPrimary),
                          onSelected: (_) => setModalState(() => selectedType = null),
                        ),
                        const SizedBox(width: 8),
                        ChoiceChip(
                          label: const Text('Bus'),
                          selected: selectedType == TransportType.bus,
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(color: selectedType == TransportType.bus ? Colors.white : AppColors.textPrimary),
                          onSelected: (_) => setModalState(() => selectedType = TransportType.bus),
                        ),
                        const SizedBox(width: 8),
                        ChoiceChip(
                          label: const Text('Train'),
                          selected: selectedType == TransportType.train,
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(color: selectedType == TransportType.train ? Colors.white : AppColors.textPrimary),
                          onSelected: (_) => setModalState(() => selectedType = TransportType.train),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Max Price
                    Text(
                      'Max Price: ₦${currentMaxPrice.toInt()}',
                      style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w600),
                    ),
                    Slider(
                      value: currentMaxPrice,
                      min: 5000,
                      max: 40000,
                      divisions: 35,
                      activeColor: AppColors.primary,
                      onChanged: (val) => setModalState(() => currentMaxPrice = val),
                    ),
                    const SizedBox(height: 16),

                    // Departure Time of Day
                    Text('Departure Time', style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: const Text('Morning (Before 12 PM)'),
                          selected: selectedTime == 'morning',
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(color: selectedTime == 'morning' ? Colors.white : AppColors.textPrimary),
                          onSelected: (sel) => setModalState(() => selectedTime = sel ? 'morning' : null),
                        ),
                        ChoiceChip(
                          label: const Text('Afternoon (12 PM - 5 PM)'),
                          selected: selectedTime == 'afternoon',
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(color: selectedTime == 'afternoon' ? Colors.white : AppColors.textPrimary),
                          onSelected: (sel) => setModalState(() => selectedTime = sel ? 'afternoon' : null),
                        ),
                        ChoiceChip(
                          label: const Text('Evening (After 5 PM)'),
                          selected: selectedTime == 'evening',
                          selectedColor: AppColors.primary,
                          labelStyle: TextStyle(color: selectedTime == 'evening' ? Colors.white : AppColors.textPrimary),
                          onSelected: (sel) => setModalState(() => selectedTime = sel ? 'evening' : null),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Apply Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          tripProvider.setFilter(
                            TripFilter(
                              transportType: selectedType,
                              maxPrice: currentMaxPrice,
                              timeOfDay: selectedTime,
                            ),
                          );
                          Navigator.pop(context);
                        },
                        child: const Text('Apply Filters', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _showSortModal() {
    final tripProvider = context.read<TripProvider>();
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.surface,
      shape: RoundedRectangleBorder(borderRadius: AppDimensions.sheetBorderRadius),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sort Trips', style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 16),
                ListTile(
                  leading: const Icon(Icons.attach_money_rounded, color: AppColors.secondary),
                  title: const Text('Cheapest First'),
                  trailing: tripProvider.sortOption == TripSortOption.cheapest ? const Icon(Icons.check, color: AppColors.secondary) : null,
                  onTap: () {
                    tripProvider.setSortOption(TripSortOption.cheapest);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.access_time_rounded, color: AppColors.primary),
                  title: const Text('Earliest Departure'),
                  trailing: tripProvider.sortOption == TripSortOption.earliest ? const Icon(Icons.check, color: AppColors.secondary) : null,
                  onTap: () {
                    tripProvider.setSortOption(TripSortOption.earliest);
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.timelapse_rounded, color: AppColors.accent),
                  title: const Text('Shortest Journey Duration'),
                  trailing: tripProvider.sortOption == TripSortOption.shortest ? const Icon(Icons.check, color: AppColors.secondary) : null,
                  onTap: () {
                    tripProvider.setSortOption(TripSortOption.shortest);
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final tripProvider = context.watch<TripProvider>();
    final trips = tripProvider.searchResults;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Explore Trips 🧭',
                style: AppTextStyles.displayMedium.copyWith(
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Discover schedules, operators, and ticket options.',
                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.textSecondary),
              ),
              const SizedBox(height: 16),

              // Search Bar & Filter Button
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (query) {
                        tripProvider.searchTrips(departure: query);
                      },
                      decoration: InputDecoration(
                        hintText: 'Search city, terminal or company...',
                        prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textSecondary),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear, size: 18),
                                onPressed: () {
                                  _searchController.clear();
                                  tripProvider.searchTrips(departure: '');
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
                  ),
                  const SizedBox(width: 10),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.tune_rounded, color: AppColors.primary),
                      onPressed: _showFilterModal,
                      tooltip: 'Filter',
                    ),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.sort_rounded, color: AppColors.primary),
                      onPressed: _showSortModal,
                      tooltip: 'Sort',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // Transport Filter Tabs
              Row(
                children: [
                  ChoiceChip(
                    label: const Text('All Trips'),
                    selected: _selectedType == null,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: _selectedType == null ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) {
                      setState(() => _selectedType = null);
                      tripProvider.setFilter(tripProvider.filter.copyWith(clearType: true));
                    },
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    avatar: Icon(
                      Icons.directions_bus_rounded,
                      size: 16,
                      color: _selectedType == TransportType.bus ? Colors.white : AppColors.textPrimary,
                    ),
                    label: const Text('Buses'),
                    selected: _selectedType == TransportType.bus,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: _selectedType == TransportType.bus ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) {
                      setState(() => _selectedType = TransportType.bus);
                      tripProvider.setFilter(tripProvider.filter.copyWith(transportType: TransportType.bus));
                    },
                  ),
                  const SizedBox(width: 8),
                  ChoiceChip(
                    avatar: Icon(
                      Icons.train_rounded,
                      size: 16,
                      color: _selectedType == TransportType.train ? Colors.white : AppColors.textPrimary,
                    ),
                    label: const Text('Trains'),
                    selected: _selectedType == TransportType.train,
                    selectedColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: _selectedType == TransportType.train ? Colors.white : AppColors.textPrimary,
                      fontWeight: FontWeight.w600,
                    ),
                    onSelected: (_) {
                      setState(() => _selectedType = TransportType.train);
                      tripProvider.setFilter(tripProvider.filter.copyWith(transportType: TransportType.train));
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              // Trip List
              Expanded(
                child: tripProvider.isLoading
                    ? ListView.builder(
                        itemCount: 4,
                        itemBuilder: (context, index) => const TripCardSkeleton(),
                      )
                    : trips.isEmpty
                        ? EmptyStateView(
                            title: 'No Trips Found',
                            message: 'No available trips match your search criteria. Try modifying your filters or searching another route.',
                            actionText: 'View All Trips',
                            onActionPressed: () {
                              _searchController.clear();
                              setState(() => _selectedType = null);
                              tripProvider.setFilter(const TripFilter());
                              tripProvider.loadAllTrips();
                            },
                          )
                        : ListView.builder(
                            itemCount: trips.length,
                            itemBuilder: (context, index) {
                              final trip = trips[index];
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
