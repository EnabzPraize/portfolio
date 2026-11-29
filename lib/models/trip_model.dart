import 'seat_model.dart';

enum TransportType {
  bus,
  train,
}

class TripModel {
  final String id;
  final String companyName;
  final String companyLogoUrl;
  final TransportType transportType;
  final String vehicleName; // e.g. "Marcopolo Luxury Coach", "Standard Gauge Railway Standard Express"
  final String vehicleNumber; // e.g. "ABC-458-XY", "NRC-EXP-004"
  final String departureCity;
  final String departureTerminal;
  final String destinationCity;
  final String destinationTerminal;
  final DateTime departureTime;
  final DateTime arrivalTime;
  final Duration duration;
  final double basePrice;
  final List<String> amenities; // e.g. ["AC", "WiFi", "USB Charging", "Snacks", "Reclining Seats"]
  final List<SeatModel> seats;
  final int totalSeats;
  final String? coachOrCarriage; // e.g. "Coach 1-4"
  final bool isActive;

  const TripModel({
    required this.id,
    required this.companyName,
    this.companyLogoUrl = '',
    required this.transportType,
    required this.vehicleName,
    required this.vehicleNumber,
    required this.departureCity,
    required this.departureTerminal,
    required this.destinationCity,
    required this.destinationTerminal,
    required this.departureTime,
    required this.arrivalTime,
    required this.duration,
    required this.basePrice,
    required this.amenities,
    required this.seats,
    required this.totalSeats,
    this.coachOrCarriage,
    this.isActive = true,
  });

  int get availableSeatsCount =>
      seats.where((s) => s.status == SeatStatus.available).length;

  bool get isBus => transportType == TransportType.bus;
  bool get isTrain => transportType == TransportType.train;

  TripModel copyWith({
    String? id,
    String? companyName,
    String? companyLogoUrl,
    TransportType? transportType,
    String? vehicleName,
    String? vehicleNumber,
    String? departureCity,
    String? departureTerminal,
    String? destinationCity,
    String? destinationTerminal,
    DateTime? departureTime,
    DateTime? arrivalTime,
    Duration? duration,
    double? basePrice,
    List<String>? amenities,
    List<SeatModel>? seats,
    int? totalSeats,
    String? coachOrCarriage,
    bool? isActive,
  }) {
    return TripModel(
      id: id ?? this.id,
      companyName: companyName ?? this.companyName,
      companyLogoUrl: companyLogoUrl ?? this.companyLogoUrl,
      transportType: transportType ?? this.transportType,
      vehicleName: vehicleName ?? this.vehicleName,
      vehicleNumber: vehicleNumber ?? this.vehicleNumber,
      departureCity: departureCity ?? this.departureCity,
      departureTerminal: departureTerminal ?? this.departureTerminal,
      destinationCity: destinationCity ?? this.destinationCity,
      destinationTerminal: destinationTerminal ?? this.destinationTerminal,
      departureTime: departureTime ?? this.departureTime,
      arrivalTime: arrivalTime ?? this.arrivalTime,
      duration: duration ?? this.duration,
      basePrice: basePrice ?? this.basePrice,
      amenities: amenities ?? this.amenities,
      seats: seats ?? this.seats,
      totalSeats: totalSeats ?? this.totalSeats,
      coachOrCarriage: coachOrCarriage ?? this.coachOrCarriage,
      isActive: isActive ?? this.isActive,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'companyName': companyName,
      'companyLogoUrl': companyLogoUrl,
      'transportType': transportType.name,
      'vehicleName': vehicleName,
      'vehicleNumber': vehicleNumber,
      'departureCity': departureCity,
      'departureTerminal': departureTerminal,
      'destinationCity': destinationCity,
      'destinationTerminal': destinationTerminal,
      'departureTime': departureTime.toIso8601String(),
      'arrivalTime': arrivalTime.toIso8601String(),
      'durationMinutes': duration.inMinutes,
      'basePrice': basePrice,
      'amenities': amenities,
      'seats': seats.map((s) => s.toJson()).toList(),
      'totalSeats': totalSeats,
      'coachOrCarriage': coachOrCarriage,
      'isActive': isActive,
    };
  }

  factory TripModel.fromJson(Map<String, dynamic> json) {
    return TripModel(
      id: json['id'] as String,
      companyName: json['companyName'] as String,
      companyLogoUrl: json['companyLogoUrl'] as String? ?? '',
      transportType: TransportType.values.firstWhere(
        (e) => e.name == json['transportType'],
        orElse: () => TransportType.bus,
      ),
      vehicleName: json['vehicleName'] as String,
      vehicleNumber: json['vehicleNumber'] as String,
      departureCity: json['departureCity'] as String,
      departureTerminal: json['departureTerminal'] as String,
      destinationCity: json['destinationCity'] as String,
      destinationTerminal: json['destinationTerminal'] as String,
      departureTime: DateTime.parse(json['departureTime'] as String),
      arrivalTime: DateTime.parse(json['arrivalTime'] as String),
      duration: Duration(minutes: json['durationMinutes'] as int),
      basePrice: (json['basePrice'] as num).toDouble(),
      amenities: List<String>.from(json['amenities'] as List),
      seats: (json['seats'] as List)
          .map((s) => SeatModel.fromJson(s as Map<String, dynamic>))
          .toList(),
      totalSeats: json['totalSeats'] as int,
      coachOrCarriage: json['coachOrCarriage'] as String?,
      isActive: json['isActive'] as bool? ?? true,
    );
  }
}
