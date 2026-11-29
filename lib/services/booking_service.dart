import '../models/booking_model.dart';
import '../mock_data/mock_bookings.dart';

abstract class BookingService {
  Future<List<BookingModel>> getUserBookings(String userId);
  Future<List<BookingModel>> getAllBookings();
  Future<BookingModel?> getBookingById(String bookingId);
  Future<BookingModel> createBooking(BookingModel booking);
  Future<BookingModel> cancelBooking(String bookingId, {String? reason});
}

class MockBookingService implements BookingService {
  final List<BookingModel> _bookings = MockBookings.getInitialBookings();

  @override
  Future<List<BookingModel>> getUserBookings(String userId) async {
    await Future.delayed(const Duration(milliseconds: 400));
    return _bookings.where((b) => b.userId == userId).toList();
  }

  @override
  Future<List<BookingModel>> getAllBookings() async {
    await Future.delayed(const Duration(milliseconds: 400));
    return List.unmodifiable(_bookings);
  }

  @override
  Future<BookingModel?> getBookingById(String bookingId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _bookings.firstWhere((b) => b.id == bookingId);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<BookingModel> createBooking(BookingModel booking) async {
    await Future.delayed(const Duration(milliseconds: 600));
    _bookings.insert(0, booking);
    return booking;
  }

  @override
  Future<BookingModel> cancelBooking(String bookingId, {String? reason}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _bookings.indexWhere((b) => b.id == bookingId);
    if (index != -1) {
      final updated = _bookings[index].copyWith(
        status: BookingStatus.cancelled,
        paymentStatus: PaymentStatus.refunded,
        cancelledAt: DateTime.now(),
        cancellationReason: reason ?? 'Cancelled by user',
      );
      _bookings[index] = updated;
      return updated;
    }
    throw Exception('Booking not found');
  }
}
