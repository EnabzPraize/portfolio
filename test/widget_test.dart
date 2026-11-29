import 'package:flutter_test/flutter_test.dart';
import 'package:transport_booking_app/app/app.dart';
import 'package:transport_booking_app/mock_data/mock_trips.dart';
import 'package:transport_booking_app/mock_data/mock_users.dart';
import 'package:transport_booking_app/models/seat_model.dart';
import 'package:transport_booking_app/models/trip_model.dart';
import 'package:transport_booking_app/providers/auth_provider.dart';
import 'package:transport_booking_app/providers/booking_provider.dart';
import 'package:transport_booking_app/providers/payment_provider.dart';
import 'package:transport_booking_app/providers/trip_provider.dart';

void main() {
  testWidgets('App renders splash screen and navigates cleanly', (WidgetTester tester) async {
    await tester.pumpWidget(const TransportBookingApp());
    expect(find.text('TransitEase'), findsOneWidget);

    // Settle splash timer and animations
    await tester.pumpAndSettle(const Duration(seconds: 3));
  });

  test('TripProvider searches and filters trips accurately', () async {
    final tripProvider = TripProvider();
    await tripProvider.loadAllTrips();

    expect(tripProvider.trips.isNotEmpty, true);

    // Search Abuja -> Lagos
    await tripProvider.searchTrips(departure: 'Abuja', destination: 'Lagos');
    for (final trip in tripProvider.searchResults) {
      expect(trip.departureCity.toLowerCase().contains('abuja'), true);
      expect(trip.destinationCity.toLowerCase().contains('lagos'), true);
    }

    // Filter by Bus only
    tripProvider.setFilter(const TripFilter(transportType: TransportType.bus));
    for (final trip in tripProvider.searchResults) {
      expect(trip.transportType, TransportType.bus);
    }
  });

  test('BookingProvider handles seat selection, prices and booking creation', () async {
    final tripProvider = TripProvider();
    await tripProvider.loadAllTrips();
    final trip = tripProvider.trips.first;

    final bookingProvider = BookingProvider();
    bookingProvider.startBookingFlow(trip);

    final seat1 = trip.seats.firstWhere((s) => s.isAvailable);
    bookingProvider.toggleSeat(seat1);

    expect(bookingProvider.selectedSeats.length, 1);
    expect(bookingProvider.totalTicketPrice, seat1.price);
    expect(bookingProvider.grandTotal, seat1.price + 1000.0); // includes service fee

    // Create booking
    final created = await bookingProvider.createNewBooking(
      userId: MockUsers.defaultUser.id,
      userEmail: MockUsers.defaultUser.email,
      paymentMethod: 'Flutterwave (Card)',
      tripProvider: tripProvider,
    );

    expect(created != null, true);
    expect(bookingProvider.userBookings.contains(created), true);
    expect(created!.bookingReference.startsWith('TRP-'), true);
  });

  test('PaymentProvider simulates payment gateway processing', () async {
    final paymentProvider = PaymentProvider();
    final success = await paymentProvider.processMockPayment(
      amount: 25000.0,
      userEmail: 'traveler@example.com',
      bookingReference: 'TRP-REF-12345',
      simulateFailure: false,
    );

    expect(success, true);
    expect(paymentProvider.state, PaymentState.success);
    expect(paymentProvider.lastResult?.isSuccess, true);
  });

  test('AuthProvider manages mock session transitions', () async {
    final authProvider = AuthProvider();

    // Login with demo account
    final success = await authProvider.login(
      email: 'emeka.okonkwo@example.com',
      password: 'password123',
    );
    expect(success, true);
    expect(authProvider.isAuthenticated, true);
    expect(authProvider.currentUser?.fullName, 'Emeka Okonkwo');

    // Logout
    await authProvider.logout();
    expect(authProvider.isAuthenticated, false);
    expect(authProvider.currentUser, null);
  });
}
