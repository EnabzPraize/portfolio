import 'passenger_model.dart';
import 'trip_model.dart';

enum BookingStatus {
  upcoming,
  completed,
  cancelled,
}

enum PaymentStatus {
  pending,
  paid,
  failed,
  refunded,
}

class BookingModel {
  final String id;
  final String bookingReference; // e.g. "TRP-ABJ-89421"
  final String userId;
  final String userEmail;
  final TripModel trip;
  final List<String> seatNumbers;
  final List<PassengerModel> passengers;
  final double ticketPrice;
  final double serviceFee;
  final double totalAmount;
  final BookingStatus status;
  final PaymentStatus paymentStatus;
  final String paymentMethod; // "Card", "Bank Transfer", "USSD"
  final String qrCodeData;
  final DateTime bookingDate;
  final DateTime? cancelledAt;
  final String? cancellationReason;

  const BookingModel({
    required this.id,
    required this.bookingReference,
    required this.userId,
    required this.userEmail,
    required this.trip,
    required this.seatNumbers,
    required this.passengers,
    required this.ticketPrice,
    required this.serviceFee,
    required this.totalAmount,
    this.status = BookingStatus.upcoming,
    this.paymentStatus = PaymentStatus.paid,
    this.paymentMethod = 'Flutterwave (Card)',
    required this.qrCodeData,
    required this.bookingDate,
    this.cancelledAt,
    this.cancellationReason,
  });

  bool get isUpcoming => status == BookingStatus.upcoming;
  bool get isCompleted => status == BookingStatus.completed;
  bool get isCancelled => status == BookingStatus.cancelled;

  BookingModel copyWith({
    String? id,
    String? bookingReference,
    String? userId,
    String? userEmail,
    TripModel? trip,
    List<String>? seatNumbers,
    List<PassengerModel>? passengers,
    double? ticketPrice,
    double? serviceFee,
    double? totalAmount,
    BookingStatus? status,
    PaymentStatus? paymentStatus,
    String? paymentMethod,
    String? qrCodeData,
    DateTime? bookingDate,
    DateTime? cancelledAt,
    String? cancellationReason,
  }) {
    return BookingModel(
      id: id ?? this.id,
      bookingReference: bookingReference ?? this.bookingReference,
      userId: userId ?? this.userId,
      userEmail: userEmail ?? this.userEmail,
      trip: trip ?? this.trip,
      seatNumbers: seatNumbers ?? this.seatNumbers,
      passengers: passengers ?? this.passengers,
      ticketPrice: ticketPrice ?? this.ticketPrice,
      serviceFee: serviceFee ?? this.serviceFee,
      totalAmount: totalAmount ?? this.totalAmount,
      status: status ?? this.status,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      qrCodeData: qrCodeData ?? this.qrCodeData,
      bookingDate: bookingDate ?? this.bookingDate,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      cancellationReason: cancellationReason ?? this.cancellationReason,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bookingReference': bookingReference,
      'userId': userId,
      'userEmail': userEmail,
      'trip': trip.toJson(),
      'seatNumbers': seatNumbers,
      'passengers': passengers.map((p) => p.toJson()).toList(),
      'ticketPrice': ticketPrice,
      'serviceFee': serviceFee,
      'totalAmount': totalAmount,
      'status': status.name,
      'paymentStatus': paymentStatus.name,
      'paymentMethod': paymentMethod,
      'qrCodeData': qrCodeData,
      'bookingDate': bookingDate.toIso8601String(),
      'cancelledAt': cancelledAt?.toIso8601String(),
      'cancellationReason': cancellationReason,
    };
  }

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] as String,
      bookingReference: json['bookingReference'] as String,
      userId: json['userId'] as String,
      userEmail: json['userEmail'] as String,
      trip: TripModel.fromJson(json['trip'] as Map<String, dynamic>),
      seatNumbers: List<String>.from(json['seatNumbers'] as List),
      passengers: (json['passengers'] as List)
          .map((p) => PassengerModel.fromJson(p as Map<String, dynamic>))
          .toList(),
      ticketPrice: (json['ticketPrice'] as num).toDouble(),
      serviceFee: (json['serviceFee'] as num).toDouble(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      status: BookingStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => BookingStatus.upcoming,
      ),
      paymentStatus: PaymentStatus.values.firstWhere(
        (e) => e.name == json['paymentStatus'],
        orElse: () => PaymentStatus.paid,
      ),
      paymentMethod: json['paymentMethod'] as String? ?? 'Flutterwave (Card)',
      qrCodeData: json['qrCodeData'] as String,
      bookingDate: DateTime.parse(json['bookingDate'] as String),
      cancelledAt: json['cancelledAt'] != null
          ? DateTime.parse(json['cancelledAt'] as String)
          : null,
      cancellationReason: json['cancellationReason'] as String?,
    );
  }
}
