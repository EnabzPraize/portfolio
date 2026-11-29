import '../models/seat_model.dart';
import '../models/trip_model.dart';

class MockTrips {
  static List<SeatModel> generateBusSeats(double basePrice, {Set<int> occupiedIndices = const {}}) {
    final List<SeatModel> seats = [];
    int seatIndex = 1;
    // 7 rows x 4 seats (2 on left, 2 on right with aisle)
    for (int row = 1; row <= 7; row++) {
      for (int col = 1; col <= 4; col++) {
        final colLetter = String.fromCharCode(64 + col); // A, B, C, D
        final seatNumber = '$row$colLetter';
        final isOcc = occupiedIndices.contains(seatIndex);
        final seatType = (col == 1 || col == 4) ? SeatType.window : SeatType.aisle;

        seats.add(
          SeatModel(
            id: 'seat_bus_$seatIndex',
            seatNumber: seatNumber,
            row: row,
            column: col,
            status: isOcc ? SeatStatus.occupied : SeatStatus.available,
            type: seatType,
            price: basePrice,
          ),
        );
        seatIndex++;
      }
    }
    return seats;
  }

  static List<SeatModel> generateTrainSeats(double basePrice, {Set<int> occupiedIndices = const {}}) {
    final List<SeatModel> seats = [];
    int seatIndex = 1;
    // 8 rows x 4 seats per coach
    for (int row = 1; row <= 8; row++) {
      for (int col = 1; col <= 4; col++) {
        final colLetter = String.fromCharCode(64 + col);
        final seatNumber = '$row$colLetter';
        final isOcc = occupiedIndices.contains(seatIndex);
        final isVip = row <= 2;

        seats.add(
          SeatModel(
            id: 'seat_train_$seatIndex',
            seatNumber: seatNumber,
            row: row,
            column: col,
            status: isOcc ? SeatStatus.occupied : SeatStatus.available,
            type: isVip ? SeatType.vip : (col == 1 || col == 4 ? SeatType.window : SeatType.aisle),
            price: isVip ? basePrice * 1.25 : basePrice,
            carriageOrCoach: 'Coach A',
          ),
        );
        seatIndex++;
      }
    }
    return seats;
  }

  static List<TripModel> getInitialTrips() {
    final now = DateTime.now();
    final tomorrow = DateTime(now.year, now.month, now.day + 1);

    return [
      // 1. Abuja -> Lagos (GIGM Bus)
      TripModel(
        id: 'trp_001',
        companyName: 'GIG Mobility',
        companyLogoUrl: '',
        transportType: TransportType.bus,
        vehicleName: 'Executive Jet Bus (Mercedes)',
        vehicleNumber: 'GIG-412-ABJ',
        departureCity: 'Abuja',
        departureTerminal: 'Utako Central Terminal, Abuja',
        destinationCity: 'Lagos',
        destinationTerminal: 'Jibowu Ultra-Modern Terminal, Lagos',
        departureTime: tomorrow.add(const Duration(hours: 6, minutes: 30)),
        arrivalTime: tomorrow.add(const Duration(hours: 17, minutes: 30)),
        duration: const Duration(hours: 11, minutes: 0),
        basePrice: 28500.0,
        amenities: ['AC', 'WiFi', 'USB Charging', 'Reclining Seats', 'Complimentary Water'],
        seats: generateBusSeats(28500.0, occupiedIndices: {3, 4, 7, 8, 12, 15, 19, 24}),
        totalSeats: 28,
      ),

      // 2. Abuja -> Lagos (Peace Mass Transit Bus)
      TripModel(
        id: 'trp_002',
        companyName: 'Peace Mass Transit',
        companyLogoUrl: '',
        transportType: TransportType.bus,
        vehicleName: 'HiAce Commuter Executive',
        vehicleNumber: 'PMT-892-FCT',
        departureCity: 'Abuja',
        departureTerminal: 'Kubwa Express Terminal, Abuja',
        destinationCity: 'Lagos',
        destinationTerminal: 'Mazamaza Terminal, Lagos',
        departureTime: tomorrow.add(const Duration(hours: 7, minutes: 0)),
        arrivalTime: tomorrow.add(const Duration(hours: 18, minutes: 30)),
        duration: const Duration(hours: 11, minutes: 30),
        basePrice: 24000.0,
        amenities: ['AC', 'USB Charging', 'Luggage Allowance 20kg'],
        seats: generateBusSeats(24000.0, occupiedIndices: {1, 2, 5, 9, 10, 14, 20}),
        totalSeats: 28,
      ),

      // 3. Abuja -> Kaduna (NRC Standard Gauge Train)
      TripModel(
        id: 'trp_003',
        companyName: 'Nigerian Railway Corp',
        companyLogoUrl: '',
        transportType: TransportType.train,
        vehicleName: 'Idu-Rigasa Express Train',
        vehicleNumber: 'NRC-KA-204',
        departureCity: 'Abuja',
        departureTerminal: 'Idu Railway Station, Abuja',
        destinationCity: 'Kaduna',
        destinationTerminal: 'Rigasa Railway Station, Kaduna',
        departureTime: tomorrow.add(const Duration(hours: 9, minutes: 45)),
        arrivalTime: tomorrow.add(const Duration(hours: 11, minutes: 50)),
        duration: const Duration(hours: 2, minutes: 5),
        basePrice: 9500.0,
        amenities: ['AC', 'Snack Bar', 'Restroom', 'Scenic Windows', 'Luggage Rack'],
        seats: generateTrainSeats(9500.0, occupiedIndices: {2, 3, 6, 11, 12, 17, 22, 29, 30}),
        totalSeats: 32,
        coachOrCarriage: 'Coach A & B',
      ),

      // 4. Lagos -> Ibadan (NRC Moniya Standard Train)
      TripModel(
        id: 'trp_004',
        companyName: 'Nigerian Railway Corp',
        companyLogoUrl: '',
        transportType: TransportType.train,
        vehicleName: 'Mobolaji Johnson High-Speed Rail',
        vehicleNumber: 'NRC-LI-101',
        departureCity: 'Lagos',
        departureTerminal: 'Mobolaji Johnson Station, Ebute Metta, Lagos',
        destinationCity: 'Ibadan',
        destinationTerminal: 'Obafemi Awolowo Station, Moniya, Ibadan',
        departureTime: tomorrow.add(const Duration(hours: 8, minutes: 0)),
        arrivalTime: tomorrow.add(const Duration(hours: 10, minutes: 20)),
        duration: const Duration(hours: 2, minutes: 20),
        basePrice: 7500.0,
        amenities: ['AC', 'Restroom', 'Luggage Compartment', 'Cafeteria'],
        seats: generateTrainSeats(7500.0, occupiedIndices: {1, 4, 9, 10, 15, 23}),
        totalSeats: 32,
        coachOrCarriage: 'Coach 1',
      ),

      // 5. Abuja -> Enugu (Chisco Transport Bus)
      TripModel(
        id: 'trp_005',
        companyName: 'Chisco Transport',
        companyLogoUrl: '',
        transportType: TransportType.bus,
        vehicleName: 'Luxury Scania Touring Coach',
        vehicleNumber: 'CSC-319-EN',
        departureCity: 'Abuja',
        departureTerminal: 'Utako Terminal, Abuja',
        destinationCity: 'Enugu',
        destinationTerminal: 'Holy Ghost Park Terminal, Enugu',
        departureTime: tomorrow.add(const Duration(hours: 7, minutes: 30)),
        arrivalTime: tomorrow.add(const Duration(hours: 15, minutes: 0)),
        duration: const Duration(hours: 7, minutes: 30),
        basePrice: 22000.0,
        amenities: ['AC', 'Movies on Board', 'Reclining Seats', 'USB Charging'],
        seats: generateBusSeats(22000.0, occupiedIndices: {2, 6, 11, 14, 18, 25}),
        totalSeats: 28,
      ),

      // 6. Enugu -> Abuja (Young Shall Grow Bus)
      TripModel(
        id: 'trp_006',
        companyName: 'The Young Shall Grow',
        companyLogoUrl: '',
        transportType: TransportType.bus,
        vehicleName: 'Royal Executive Coach',
        vehicleNumber: 'YSG-551-ABJ',
        departureCity: 'Enugu',
        departureTerminal: 'Old Park Terminal, Enugu',
        destinationCity: 'Abuja',
        destinationTerminal: 'Mararaba / Utako Park, Abuja',
        departureTime: tomorrow.add(const Duration(hours: 8, minutes: 15)),
        arrivalTime: tomorrow.add(const Duration(hours: 15, minutes: 45)),
        duration: const Duration(hours: 7, minutes: 30),
        basePrice: 21500.0,
        amenities: ['AC', 'USB Charging', 'Music/Entertainment'],
        seats: generateBusSeats(21500.0, occupiedIndices: {3, 5, 8, 12, 19}),
        totalSeats: 28,
      ),

      // 7. Lagos -> Abuja (ABC Transport Coach)
      TripModel(
        id: 'trp_007',
        companyName: 'ABC Transport',
        companyLogoUrl: '',
        transportType: TransportType.bus,
        vehicleName: 'Executive Coach VIP',
        vehicleNumber: 'ABC-774-LG',
        departureCity: 'Lagos',
        departureTerminal: 'Amuwo Odofin Terminal, Lagos',
        destinationCity: 'Abuja',
        destinationTerminal: 'Gwagwalada / Utako Terminal, Abuja',
        departureTime: tomorrow.add(const Duration(hours: 6, minutes: 0)),
        arrivalTime: tomorrow.add(const Duration(hours: 17, minutes: 0)),
        duration: const Duration(hours: 11, minutes: 0),
        basePrice: 31000.0,
        amenities: ['AC', 'WiFi', 'Snacks', 'Reclining Seats', 'Rest Stop Dining'],
        seats: generateBusSeats(31000.0, occupiedIndices: {1, 2, 7, 10, 16, 21, 22}),
        totalSeats: 28,
      ),
    ];
  }

  static const List<String> popularCities = [
    'Abuja',
    'Lagos',
    'Enugu',
    'Kaduna',
    'Ibadan',
    'Port Harcourt',
    'Benin City',
    'Owerri',
    'Kano',
    'Calabar',
  ];
}
