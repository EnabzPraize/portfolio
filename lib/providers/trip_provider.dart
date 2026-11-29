import 'package:flutter/material.dart';
import '../models/seat_model.dart';
import '../models/trip_model.dart';
import '../services/trip_service.dart';

enum TripSortOption {
  cheapest,
  earliest,
  shortest,
}

class TripFilter {
  final TransportType? transportType;
  final double? maxPrice;
  final String? timeOfDay; // 'morning', 'afternoon', 'evening'

  const TripFilter({
    this.transportType,
    this.maxPrice,
    this.timeOfDay,
  });

  TripFilter copyWith({
    TransportType? transportType,
    double? maxPrice,
    String? timeOfDay,
    bool clearType = false,
  }) {
    return TripFilter(
      transportType: clearType ? null : (transportType ?? this.transportType),
      maxPrice: maxPrice ?? this.maxPrice,
      timeOfDay: timeOfDay ?? this.timeOfDay,
    );
  }
}

class TripProvider extends ChangeNotifier {
  final TripService _tripService;

  List<TripModel> _trips = [];
  List<TripModel> _filteredTrips = [];
  TripModel? _selectedTrip;
  bool _isLoading = false;
  String? _errorMessage;

  // Search parameters
  String _searchDeparture = '';
  String _searchDestination = '';
  DateTime? _searchDate;
  int _searchPassengers = 1;
  TransportType? _searchType;

  // Filter & Sort
  TripFilter _filter = const TripFilter();
  TripSortOption _sortOption = TripSortOption.cheapest;

  TripProvider({TripService? tripService})
      : _tripService = tripService ?? MockTripService() {
    loadAllTrips();
  }

  List<TripModel> get trips => _trips;
  List<TripModel> get searchResults => _filteredTrips;
  TripModel? get selectedTrip => _selectedTrip;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  String get searchDeparture => _searchDeparture;
  String get searchDestination => _searchDestination;
  DateTime? get searchDate => _searchDate;
  int get searchPassengers => _searchPassengers;
  TransportType? get searchType => _searchType;
  TripFilter get filter => _filter;
  TripSortOption get sortOption => _sortOption;

  void setSearchParameters({
    required String departure,
    required String destination,
    DateTime? date,
    int passengers = 1,
    TransportType? transportType,
  }) {
    _searchDeparture = departure;
    _searchDestination = destination;
    _searchDate = date;
    _searchPassengers = passengers;
    _searchType = transportType;
    notifyListeners();
  }

  void swapSearchLocations() {
    final temp = _searchDeparture;
    _searchDeparture = _searchDestination;
    _searchDestination = temp;
    notifyListeners();
  }

  Future<void> loadAllTrips() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _trips = await _tripService.getAllTrips();
      _applySearchAndFilter();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'We couldn\'t load available trips. Please check your connection and try again.';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchTrips({
    String? departure,
    String? destination,
    DateTime? date,
    TransportType? transportType,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    if (departure != null) _searchDeparture = departure;
    if (destination != null) _searchDestination = destination;
    if (date != null) _searchDate = date;
    if (transportType != null) _searchType = transportType;
    notifyListeners();

    try {
      final results = await _tripService.searchTrips(
        departure: _searchDeparture,
        destination: _searchDestination,
        date: _searchDate,
        transportType: _searchType,
      );
      _trips = await _tripService.getAllTrips();
      _filteredTrips = results;
      _applyFilterAndSorting();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Search failed. Please try again.';
      _isLoading = false;
      notifyListeners();
    }
  }

  void selectTrip(TripModel trip) {
    _selectedTrip = trip;
    notifyListeners();
  }

  void clearSelectedTrip() {
    _selectedTrip = null;
    notifyListeners();
  }

  void setFilter(TripFilter filter) {
    _filter = filter;
    _applyFilterAndSorting();
    notifyListeners();
  }

  void setSortOption(TripSortOption sort) {
    _sortOption = sort;
    _applyFilterAndSorting();
    notifyListeners();
  }

  void _applySearchAndFilter() {
    _filteredTrips = List.from(_trips);
    _applyFilterAndSorting();
  }

  void _applyFilterAndSorting() {
    var result = List<TripModel>.from(_filteredTrips);

    // Apply Search criteria if any
    if (_searchDeparture.isNotEmpty) {
      result = result.where((t) => t.departureCity.toLowerCase().contains(_searchDeparture.toLowerCase())).toList();
    }
    if (_searchDestination.isNotEmpty) {
      result = result.where((t) => t.destinationCity.toLowerCase().contains(_searchDestination.toLowerCase())).toList();
    }
    if (_searchType != null) {
      result = result.where((t) => t.transportType == _searchType).toList();
    }

    // Apply Filters
    if (_filter.transportType != null) {
      result = result.where((t) => t.transportType == _filter.transportType).toList();
    }
    if (_filter.maxPrice != null) {
      result = result.where((t) => t.basePrice <= _filter.maxPrice!).toList();
    }
    if (_filter.timeOfDay != null) {
      if (_filter.timeOfDay == 'morning') {
        result = result.where((t) => t.departureTime.hour < 12).toList();
      } else if (_filter.timeOfDay == 'afternoon') {
        result = result.where((t) => t.departureTime.hour >= 12 && t.departureTime.hour < 17).toList();
      } else if (_filter.timeOfDay == 'evening') {
        result = result.where((t) => t.departureTime.hour >= 17).toList();
      }
    }

    // Apply Sorting
    switch (_sortOption) {
      case TripSortOption.cheapest:
        result.sort((a, b) => a.basePrice.compareTo(b.basePrice));
        break;
      case TripSortOption.earliest:
        result.sort((a, b) => a.departureTime.compareTo(b.departureTime));
        break;
      case TripSortOption.shortest:
        result.sort((a, b) => a.duration.compareTo(b.duration));
        break;
    }

    _filteredTrips = result;
  }

  // Admin Operations
  Future<void> addTrip(TripModel trip) async {
    _isLoading = true;
    notifyListeners();
    await _tripService.createTrip(trip);
    await loadAllTrips();
  }

  Future<void> updateTrip(TripModel trip) async {
    _isLoading = true;
    notifyListeners();
    await _tripService.updateTrip(trip);
    await loadAllTrips();
  }

  Future<void> deleteTrip(String tripId) async {
    _isLoading = true;
    notifyListeners();
    await _tripService.deleteTrip(tripId);
    await loadAllTrips();
  }

  Future<void> releaseSeats(String tripId, List<String> seatNumbers) async {
    await _tripService.updateSeatStatus(tripId, seatNumbers, SeatStatus.available);
    await loadAllTrips();
    if (_selectedTrip != null && _selectedTrip!.id == tripId) {
      _selectedTrip = await _tripService.getTripById(tripId);
      notifyListeners();
    }
  }

  Future<void> occupySeats(String tripId, List<String> seatNumbers) async {
    await _tripService.updateSeatStatus(tripId, seatNumbers, SeatStatus.occupied);
    await loadAllTrips();
    if (_selectedTrip != null && _selectedTrip!.id == tripId) {
      _selectedTrip = await _tripService.getTripById(tripId);
      notifyListeners();
    }
  }
}
