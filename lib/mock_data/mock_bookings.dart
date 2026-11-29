import '../models/booking_model.dart';
import '../models/passenger_model.dart';
import 'mock_trips.dart';

class MockBookings {
  static List<BookingModel> getInitialBookings() {
    final trips = MockTrips.getInitialTrips();
    final now = DateTime.now();

    return [
      // 1. Upcoming booking
      BookingModel(
        id: 'bkg_001',
        bookingReference: 'TRP-ABJ-89421',
        userId: 'usr_001',
        userEmail: 'emeka.okonkwo@example.com',
        trip: trips[0], // GIGM Abuja -> Lagos
        seatNumbers: ['3A', '3B'],
        passengers: const [
          PassengerModel(
            fullName: 'Emeka Okonkwo',
            phoneNumber: '+234 803 123 4567',
            email: 'emeka.okonkwo@example.com',
            seatNumber: '3A',
            idType: 'National ID (NIN)',
            idNumber: '92837461928',
          ),
          PassengerModel(
            fullName: 'Ngozi Okonkwo',
            phoneNumber: '+234 803 999 1122',
            email: 'ngozi.o@example.com',
            seatNumber: '3B',
            idType: 'National ID (NIN)',
            idNumber: '44592019382',
          ),
        ],
        ticketPrice: 57000.0,
        serviceFee: 1500.0,
        totalAmount: 58500.0,
        status: BookingStatus.upcoming,
        paymentStatus: PaymentStatus.paid,
        paymentMethod: 'Flutterwave (Card)',
        qrCodeData: 'TRP-ABJ-89421|GIGM|ABJ-LOS|SEATS:3A,3B|PAID:58500',
        bookingDate: now.subtract(const Duration(days: 1, hours: 4)),
      ),

      // 2. Upcoming booking (Train Abuja -> Kaduna)
      BookingModel(
        id: 'bkg_002',
        bookingReference: 'TRP-KAD-11093',
        userId: 'usr_001',
        userEmail: 'emeka.okonkwo@example.com',
        trip: trips[2], // Train Abuja -> Kaduna
        seatNumbers: ['2C'],
        passengers: const [
          PassengerModel(
            fullName: 'Emeka Okonkwo',
            phoneNumber: '+234 803 123 4567',
            email: 'emeka.okonkwo@example.com',
            seatNumber: '2C',
            idType: "Voter's Card",
            idNumber: 'VIN-992384102',
          ),
        ],
        ticketPrice: 11875.0,
        serviceFee: 800.0,
        totalAmount: 12675.0,
        status: BookingStatus.upcoming,
        paymentStatus: PaymentStatus.paid,
        paymentMethod: 'Flutterwave (Bank Transfer)',
        qrCodeData: 'TRP-KAD-11093|NRC|ABJ-KAD|SEATS:2C|PAID:12675',
        bookingDate: now.subtract(const Duration(days: 2)),
      ),

      // 3. Completed booking (Lagos -> Ibadan Train)
      BookingModel(
        id: 'bkg_003',
        bookingReference: 'TRP-IBD-55029',
        userId: 'usr_001',
        userEmail: 'emeka.okonkwo@example.com',
        trip: trips[3].copyWith(
          departureTime: now.subtract(const Duration(days: 14, hours: 8)),
          arrivalTime: now.subtract(const Duration(days: 14, hours: 5)),
        ),
        seatNumbers: ['4A', '4B'],
        passengers: const [
          PassengerModel(
            fullName: 'Emeka Okonkwo',
            phoneNumber: '+234 803 123 4567',
            email: 'emeka.okonkwo@example.com',
            seatNumber: '4A',
          ),
          PassengerModel(
            fullName: 'Babatunde Adeleke',
            phoneNumber: '+234 809 777 2233',
            email: 'babatunde.a@example.com',
            seatNumber: '4B',
          ),
        ],
        ticketPrice: 15000.0,
        serviceFee: 1000.0,
        totalAmount: 16000.0,
        status: BookingStatus.completed,
        paymentStatus: PaymentStatus.paid,
        paymentMethod: 'Flutterwave (Card)',
        qrCodeData: 'TRP-IBD-55029|NRC|LOS-IBD|COMPLETED',
        bookingDate: now.subtract(const Duration(days: 16)),
      ),

      // 4. Cancelled booking
      BookingModel(
        id: 'bkg_004',
        bookingReference: 'TRP-ENG-77301',
        userId: 'usr_001',
        userEmail: 'emeka.okonkwo@example.com',
        trip: trips[4],
        seatNumbers: ['5D'],
        passengers: const [
          PassengerModel(
            fullName: 'Emeka Okonkwo',
            phoneNumber: '+234 803 123 4567',
            email: 'emeka.okonkwo@example.com',
            seatNumber: '5D',
          ),
        ],
        ticketPrice: 22000.0,
        serviceFee: 1000.0,
        totalAmount: 23000.0,
        status: BookingStatus.cancelled,
        paymentStatus: PaymentStatus.refunded,
        paymentMethod: 'Flutterwave (Card)',
        qrCodeData: 'TRP-ENG-77301|CANCELLED',
        bookingDate: now.subtract(const Duration(days: 20)),
        cancelledAt: now.subtract(const Duration(days: 19)),
        cancellationReason: 'Change of schedule by traveler',
      ),
    ];
  }
}
