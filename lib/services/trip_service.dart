import '../models/seat_model.dart';
import '../models/trip_model.dart';
import '../mock_data/mock_trips.dart';

abstract class TripService {
  Future<List<TripModel>> getAllTrips();
  Future<List<TripModel>> searchTrips({
    required String departure,
    required String destination,
    DateTime? date,
    TransportType? transportType,
  });
  Future<TripModel?> getTripById(String id);
  Future<TripModel> createTrip(TripModel trip);
  Future<TripModel> updateTrip(TripModel trip);
  Future<void> deleteTrip(String tripId);
  Future<void> updateSeatStatus(String tripId, List<String> seatNumbers, SeatStatus newStatus);
}

class MockTripService implements TripService {
  final List<TripModel> _trips = MockTrips.getInitialTrips();

  @override
  Future<List<TripModel>> getAllTrips() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_trips);
  }

  @override
  Future<List<TripModel>> searchTrips({
    required String departure,
    required String destination,
    DateTime? date,
    TransportType? transportType,
  }) async {
    await Future.delayed(const Duration(milliseconds: 500));

    return _trips.where((trip) {
      final matchDep = departure.isEmpty ||
          trip.departureCity.toLowerCase().contains(departure.toLowerCase());
      final matchDest = destination.isEmpty ||
          trip.destinationCity.toLowerCase().contains(destination.toLowerCase());
      final matchType = transportType == null || trip.transportType == transportType;

      return matchDep && matchDest && matchType && trip.isActive;
    }).toList();
  }

  @override
  Future<TripModel?> getTripById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _trips.firstWhere((t) => t.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<TripModel> createTrip(TripModel trip) async {
    await Future.delayed(const Duration(milliseconds: 400));
    _trips.insert(0, trip);
    return trip;
  }

  @override
  Future<TripModel> updateTrip(TripModel trip) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final index = _trips.indexWhere((t) => t.id == trip.id);
    if (index != -1) {
      _trips[index] = trip;
      return trip;
    }
    throw Exception('Trip not found');
  }

  @override
  Future<void> deleteTrip(String tripId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    _trips.removeWhere((t) => t.id == tripId);
  }

  @override
  Future<void> updateSeatStatus(
    String tripId,
    List<String> seatNumbers,
    SeatStatus newStatus,
  ) async {
    final index = _trips.indexWhere((t) => t.id == tripId);
    if (index != -1) {
      final trip = _trips[index];
      final updatedSeats = trip.seats.map((seat) {
        if (seatNumbers.contains(seat.seatNumber)) {
          return seat.copyWith(status: newStatus);
        }
        return seat;
      }).toList();

      _trips[index] = trip.copyWith(seats: updatedSeats);
    }
  }
}
