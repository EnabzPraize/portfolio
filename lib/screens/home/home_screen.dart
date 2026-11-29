import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../app/routes.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimensions.dart';
import '../../app/theme/app_text_styles.dart';
import '../../mock_data/mock_trips.dart';
import '../../models/trip_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/booking_provider.dart';
import '../../providers/notification_provider.dart';
import '../../providers/trip_provider.dart';
import '../../utils/date_time_utils.dart';
import '../../widgets/cards/popular_route_card.dart';
import '../../widgets/cards/trip_card.dart';
import '../../widgets/common/app_button.dart';
import '../../widgets/common/section_header.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback onNavigateToExplore;

  const HomeScreen({
    super.key,
    required this.onNavigateToExplore,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedFrom = 'Abuja';
  String _selectedTo = 'Lagos';
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  int _passengerCount = 1;
  TransportType? _selectedTransportType; // null = all

  void _swapLocations() {
    setState(() {
      final temp = _selectedFrom;
      _selectedFrom = _selectedTo;
      _selectedTo = temp;
    });
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: AppColors.textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  void _showCityPicker({required bool isFrom}) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(borderRadius: AppDimensions.sheetBorderRadius),
      backgroundColor: AppColors.surface,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isFrom ? 'Select Departure City' : 'Select Destination City',
                  style: AppTextStyles.titleLarge.copyWith(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 10,
                  children: MockTrips.popularCities.map((city) {
                    final isCurrent = (isFrom ? _selectedFrom : _selectedTo) == city;
                    return ChoiceChip(
                      label: Text(city),
                      selected: isCurrent,
                      selectedColor: AppColors.primary,
                      labelStyle: TextStyle(
                        color: isCurrent ? Colors.white : AppColors.textPrimary,
                        fontWeight: isCurrent ? FontWeight.bold : FontWeight.w500,
                      ),
                      onSelected: (selected) {
                        if (selected) {
                          setState(() {
                            if (isFrom) {
                              _selectedFrom = city;
                            } else {
                              _selectedTo = city;
                            }
                          });
                          Navigator.pop(context);
                        }
                      },
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _executeSearch() {
    final tripProvider = context.read<TripProvider>();
    tripProvider.setSearchParameters(
      departure: _selectedFrom,
      destination: _selectedTo,
      date: _selectedDate,
      passengers: _passengerCount,
      transportType: _selectedTransportType,
    );
    tripProvider.searchTrips(
      departure: _selectedFrom,
      destination: _selectedTo,
      date: _selectedDate,
      transportType: _selectedTransportType,
    );

    Navigator.of(context).pushNamed(AppRoutes.searchResults);
  }

  @override
  Widget build(BuildContext context) {
    final authUser = context.watch<AuthProvider>().currentUser;
    final unreadNotifs = context.watch<NotificationProvider>().unreadCount;
    final tripProvider = context.watch<TripProvider>();
    final upcomingBookings = context.watch<BookingProvider>().upcomingBookings;

    final greeting = DateTime.now().hour < 12
        ? 'Good morning'
        : (DateTime.now().hour < 17 ? 'Good afternoon' : 'Good evening');

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await tripProvider.loadAllTrips();
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.screenPadding, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Header: Greeting, Avatar & Notifications
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 22,
                          backgroundColor: AppColors.primaryLight,
                          child: Text(
                            authUser?.fullName.substring(0, 1).toUpperCase() ?? 'U',
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              greeting,
                              style: AppTextStyles.caption.copyWith(color: AppColors.textSecondary),
                            ),
                            Text(
                              authUser?.fullName.split(' ').first ?? 'Traveler',
                              style: AppTextStyles.titleMedium.copyWith(
                                fontWeight: FontWeight.w700,
                                color: AppColors.textPrimary,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    // Notification Button
                    Stack(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.border),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.notifications_none_rounded, color: AppColors.textPrimary, size: 22),
                            onPressed: () => Navigator.of(context).pushNamed(AppRoutes.notifications),
                          ),
                        ),
                        if (unreadNotifs > 0)
                          Positioned(
                            top: 8,
                            right: 8,
                            child: Container(
                              width: 9,
                              height: 9,
                              decoration: const BoxDecoration(
                                color: AppColors.error,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Main Booking Card: "Where are you going?"
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: AppDimensions.cardBorderRadius,
                    border: Border.all(color: AppColors.border, width: 1.2),
                    boxShadow: AppColors.softShadow,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Where are you going?',
                        style: AppTextStyles.headlineSmall.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Transport Type Selector Chips (All, Bus, Train)
                      Row(
                        children: [
                          ChoiceChip(
                            label: const Text('All Types'),
                            selected: _selectedTransportType == null,
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: _selectedTransportType == null ? Colors.white : AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                            onSelected: (_) => setState(() => _selectedTransportType = null),
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            avatar: Icon(
                              Icons.directions_bus_rounded,
                              size: 15,
                              color: _selectedTransportType == TransportType.bus ? Colors.white : AppColors.textPrimary,
                            ),
                            label: const Text('Bus'),
                            selected: _selectedTransportType == TransportType.bus,
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: _selectedTransportType == TransportType.bus ? Colors.white : AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                            onSelected: (_) => setState(() => _selectedTransportType = TransportType.bus),
                          ),
                          const SizedBox(width: 8),
                          ChoiceChip(
                            avatar: Icon(
                              Icons.train_rounded,
                              size: 15,
                              color: _selectedTransportType == TransportType.train ? Colors.white : AppColors.textPrimary,
                            ),
                            label: const Text('Train'),
                            selected: _selectedTransportType == TransportType.train,
                            selectedColor: AppColors.primary,
                            labelStyle: TextStyle(
                              color: _selectedTransportType == TransportType.train ? Colors.white : AppColors.textPrimary,
                              fontWeight: FontWeight.w600,
                              fontSize: 12,
                            ),
                            onSelected: (_) => setState(() => _selectedTransportType = TransportType.train),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // Location Selector (From / To with Swap)
                      Stack(
                        alignment: Alignment.centerRight,
                        children: [
                          Column(
                            children: [
                              // From
                              InkWell(
                                onTap: () => _showCityPicker(isFrom: true),
                                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.trip_origin_rounded, color: AppColors.secondary, size: 20),
                                      const SizedBox(width: 12),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('From', style: AppTextStyles.caption.copyWith(fontSize: 11)),
                                          Text(_selectedFrom, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              const SizedBox(height: 10),
                              // To
                              InkWell(
                                onTap: () => _showCityPicker(isFrom: false),
                                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                                  decoration: BoxDecoration(
                                    color: AppColors.background,
                                    borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                                    border: Border.all(color: AppColors.border),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.location_on_rounded, color: AppColors.primary, size: 20),
                                      const SizedBox(width: 12),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('To', style: AppTextStyles.caption.copyWith(fontSize: 11)),
                                          Text(_selectedTo, style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.w700)),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),

                          // Swap Button
                          Positioned(
                            right: 16,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.border, width: 1.5),
                                boxShadow: AppColors.cardShadow,
                              ),
                              child: IconButton(
                                icon: const Icon(Icons.swap_vert_rounded, color: AppColors.primary, size: 20),
                                onPressed: _swapLocations,
                                tooltip: 'Swap Locations',
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      // Date & Passengers Row
                      Row(
                        children: [
                          // Date Picker
                          Expanded(
                            flex: 3,
                            child: InkWell(
                              onTap: _pickDate,
                              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                                decoration: BoxDecoration(
                                  color: AppColors.background,
                                  borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                                  border: Border.all(color: AppColors.border),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.calendar_today_rounded, size: 18, color: AppColors.textSecondary),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text('Departure', style: AppTextStyles.caption.copyWith(fontSize: 11)),
                                          Text(
                                            DateTimeUtils.formatShortDate(_selectedDate),
                                            style: AppTextStyles.bodyMedium.copyWith(fontWeight: FontWeight.w700),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),

                          // Passengers Counter
                          Expanded(
                            flex: 2,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                              decoration: BoxDecoration(
                                color: AppColors.background,
                                borderRadius: BorderRadius.circular(AppDimensions.radiusM),
                                border: Border.all(color: AppColors.border),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  InkWell(
                                    onTap: _passengerCount > 1
                                        ? () => setState(() => _passengerCount--)
                                        : null,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(color: AppColors.border),
                                      ),
                                      child: const Icon(Icons.remove, size: 14, color: AppColors.textPrimary),
                                    ),
                                  ),
                                  Column(
                                    children: [
                                      Text('Travelers', style: AppTextStyles.caption.copyWith(fontSize: 10)),
                                      Text(
                                        '$_passengerCount',
                                        style: AppTextStyles.titleSmall.copyWith(fontWeight: FontWeight.w700),
                                      ),
                                    ],
                                  ),
                                  InkWell(
                                    onTap: _passengerCount < 6
                                        ? () => setState(() => _passengerCount++)
                                        : null,
                                    child: Container(
                                      padding: const EdgeInsets.all(4),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(color: AppColors.border),
                                      ),
                                      child: const Icon(Icons.add, size: 14, color: AppColors.textPrimary),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Primary Search Trips Button
                      AppButton(
                        text: 'Search Trips',
                        onPressed: _executeSearch,
                        variant: AppButtonVariant.primary,
                        icon: Icons.search_rounded,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Recent / Next Booking snippet if available
                if (upcomingBookings.isNotEmpty) ...[
                  SectionHeader(
                    title: 'Next Journey 🎫',
                    actionText: 'View All',
                    onActionPressed: () => Navigator.of(context).pushNamed(AppRoutes.myBookings),
                  ),
                  Container(
                    margin: const EdgeInsets.only(bottom: 20),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.primary, AppColors.primaryLight],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: AppDimensions.cardBorderRadius,
                      boxShadow: AppColors.cardShadow,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                upcomingBookings.first.bookingReference,
                                style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                              ),
                            ),
                            Text(
                              upcomingBookings.first.trip.companyName,
                              style: const TextStyle(color: Colors.white70, fontSize: 12),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '${upcomingBookings.first.trip.departureCity} → ${upcomingBookings.first.trip.destinationCity}',
                          style: AppTextStyles.titleLarge.copyWith(color: Colors.white, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${DateTimeUtils.formatFullDate(upcomingBookings.first.trip.departureTime)} • ${DateTimeUtils.formatTime(upcomingBookings.first.trip.departureTime)}',
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Seat: ${upcomingBookings.first.seatNumbers.join(", ")}',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.secondary,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                                minimumSize: const Size(80, 32),
                              ),
                              onPressed: () {
                                context.read<BookingProvider>().setCurrentBooking(upcomingBookings.first);
                                Navigator.of(context).pushNamed(AppRoutes.digitalTicket);
                              },
                              child: const Text('View Ticket', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],

                // Popular Routes
                SectionHeader(
                  title: 'Popular Routes',
                  actionText: 'See All',
                  onActionPressed: widget.onNavigateToExplore,
                ),
                SizedBox(
                  height: 142,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      PopularRouteCard(
                        fromCity: 'Abuja',
                        toCity: 'Lagos',
                        startingPrice: '₦24,000',
                        transportType: 'Bus',
                        icon: Icons.directions_bus_rounded,
                        onTap: () {
                          setState(() {
                            _selectedFrom = 'Abuja';
                            _selectedTo = 'Lagos';
                          });
                          _executeSearch();
                        },
                      ),
                      PopularRouteCard(
                        fromCity: 'Abuja',
                        toCity: 'Kaduna',
                        startingPrice: '₦9,500',
                        transportType: 'Train',
                        icon: Icons.train_rounded,
                        onTap: () {
                          setState(() {
                            _selectedFrom = 'Abuja';
                            _selectedTo = 'Kaduna';
                            _selectedTransportType = TransportType.train;
                          });
                          _executeSearch();
                        },
                      ),
                      PopularRouteCard(
                        fromCity: 'Lagos',
                        toCity: 'Ibadan',
                        startingPrice: '₦7,500',
                        transportType: 'Train',
                        icon: Icons.train_rounded,
                        onTap: () {
                          setState(() {
                            _selectedFrom = 'Lagos';
                            _selectedTo = 'Ibadan';
                            _selectedTransportType = TransportType.train;
                          });
                          _executeSearch();
                        },
                      ),
                      PopularRouteCard(
                        fromCity: 'Abuja',
                        toCity: 'Enugu',
                        startingPrice: '₦21,500',
                        transportType: 'Bus',
                        icon: Icons.directions_bus_rounded,
                        onTap: () {
                          setState(() {
                            _selectedFrom = 'Abuja';
                            _selectedTo = 'Enugu';
                          });
                          _executeSearch();
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Recommended Trips
                SectionHeader(
                  title: 'Recommended Trips',
                  actionText: 'Explore More',
                  onActionPressed: widget.onNavigateToExplore,
                ),
                const SizedBox(height: 8),

                if (tripProvider.trips.isEmpty)
                  const Center(child: CircularProgressIndicator())
                else
                  ...tripProvider.trips.take(3).map((trip) {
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
                  }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
