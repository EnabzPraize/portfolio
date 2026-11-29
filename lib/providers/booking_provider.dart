import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/booking_model.dart';
import '../models/passenger_model.dart';
import '../models/seat_model.dart';
import '../models/trip_model.dart';
import '../services/booking_service.dart';
import 'trip_provider.dart';

class BookingProvider extends ChangeNotifier {
  final BookingService _bookingService;

  List<BookingModel> _userBookings = [];
  List<BookingModel> _allBookings = []; // For admin view
  BookingModel? _currentBooking; // Just completed or currently viewed booking
  bool _isLoading = false;
  String? _errorMessage;

  // In-flight booking state
  List<SeatModel> _selectedSeats = [];
  List<PassengerModel> _passengers = [];
  TripModel? _bookingTrip;

  BookingProvider({BookingService? bookingService})
      : _bookingService = bookingService ?? MockBookingService() {
    loadUserBookings('usr_001');
  }

  List<BookingModel> get userBookings => _userBookings;
  List<BookingModel> get allBookings => _allBookings;
  BookingModel? get currentBooking => _currentBooking;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  List<SeatModel> get selectedSeats => _selectedSeats;
  List<PassengerModel> get passengers => _passengers;
  TripModel? get bookingTrip => _bookingTrip;

  // Filtered booking lists
  List<BookingModel> get upcomingBookings =>
      _userBookings.where((b) => b.isUpcoming).toList();

  List<BookingModel> get completedBookings =>
      _userBookings.where((b) => b.isCompleted).toList();

  List<BookingModel> get cancelledBookings =>
      _userBookings.where((b) => b.isCancelled).toList();

  // Price computations
  double get totalTicketPrice =>
      _selectedSeats.fold(0.0, (sum, seat) => sum + seat.price);

  double get serviceFee => _selectedSeats.isEmpty ? 0.0 : 1000.0;

  double get grandTotal => totalTicketPrice + serviceFee;

  void startBookingFlow(TripModel trip) {
    _bookingTrip = trip;
    _selectedSeats = [];
    _passengers = [];
    notifyListeners();
  }

  void toggleSeat(SeatModel seat) {
    final exists = _selectedSeats.any((s) => s.seatNumber == seat.seatNumber);
    if (exists) {
      _selectedSeats.removeWhere((s) => s.seatNumber == seat.seatNumber);
    } else {
      _selectedSeats.add(seat);
    }
    notifyListeners();
  }

  bool isSeatSelected(String seatNumber) {
    return _selectedSeats.any((s) => s.seatNumber == seatNumber);
  }

  void clearSelectedSeats() {
    _selectedSeats.clear();
    notifyListeners();
  }

  void setPassengers(List<PassengerModel> passengersList) {
    _passengers = passengersList;
    notifyListeners();
  }

  void updatePassenger(int index, PassengerModel passenger) {
    if (index >= 0 && index < _passengers.length) {
      _passengers[index] = passenger;
      notifyListeners();
    }
  }

  Future<void> loadUserBookings(String userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _userBookings = await _bookingService.getUserBookings(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Could not load your bookings.';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadAllBookings() async {
    _isLoading = true;
    notifyListeners();

    try {
      _allBookings = await _bookingService.getAllBookings();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = 'Could not load all bookings.';
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<BookingModel?> createNewBooking({
    required String userId,
    required String userEmail,
    required String paymentMethod,
    required TripProvider tripProvider,
  }) async {
    if (_bookingTrip == null || _selectedSeats.isEmpty) {
      _errorMessage = 'No trip or seats selected.';
      notifyListeners();
      return null;
    }

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final String refId = 'TRP-${_bookingTrip!.departureCity.substring(0, 3).toUpperCase()}-${(10000 + DateTime.now().millisecond * 89 % 89999).toInt()}';
      final seatNumbers = _selectedSeats.map((s) => s.seatNumber).toList();

      final newBooking = BookingModel(
        id: const Uuid().v4(),
        bookingReference: refId,
        userId: userId,
        userEmail: userEmail,
        trip: _bookingTrip!,
        seatNumbers: seatNumbers,
        passengers: _passengers,
        ticketPrice: totalTicketPrice,
        serviceFee: serviceFee,
        totalAmount: grandTotal,
        status: BookingStatus.upcoming,
        paymentStatus: PaymentStatus.paid,
        paymentMethod: paymentMethod,
        qrCodeData: '$refId|${_bookingTrip!.companyName}|${_bookingTrip!.departureCity}-${_bookingTrip!.destinationCity}|SEATS:${seatNumbers.join(",")}|PAID:$grandTotal',
        bookingDate: DateTime.now(),
      );

      final created = await _bookingService.createBooking(newBooking);
      _currentBooking = created;
      _userBookings.insert(0, created);

      // Mark seats as occupied in trip provider
      await tripProvider.occupySeats(_bookingTrip!.id, seatNumbers);

      _isLoading = false;
      notifyListeners();
      return created;
    } catch (e) {
      _errorMessage = 'Failed to create booking. Please try again.';
      _isLoading = false;
      notifyListeners();
      return null;
    }
  }

  Future<bool> cancelBooking(
    String bookingId, {
    String? reason,
    TripProvider? tripProvider,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updatedBooking = await _bookingService.cancelBooking(bookingId, reason: reason);
      
      // Update in user list
      final index = _userBookings.indexWhere((b) => b.id == bookingId);
      if (index != -1) {
        _userBookings[index] = updatedBooking;
      }

      if (_currentBooking?.id == bookingId) {
        _currentBooking = updatedBooking;
      }

      // Free seats in trip provider
      if (tripProvider != null) {
        await tripProvider.releaseSeats(
          updatedBooking.trip.id,
          updatedBooking.seatNumbers,
        );
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = 'Failed to cancel booking. Please try again.';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  void setCurrentBooking(BookingModel booking) {
    _currentBooking = booking;
    notifyListeners();
  }

  void resetBookingState() {
    _selectedSeats = [];
    _passengers = [];
    _bookingTrip = null;
    _errorMessage = null;
    notifyListeners();
  }
}
