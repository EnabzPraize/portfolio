enum SeatStatus {
  available,
  selected,
  occupied,
  unavailable,
}

enum SeatType {
  standard,
  window,
  aisle,
  vip,
}

class SeatModel {
  final String id;
  final String seatNumber; // e.g. "1A", "1B", "12", "C1-14"
  final int row;
  final int column;
  final SeatStatus status;
  final SeatType type;
  final double price;
  final String? carriageOrCoach; // For trains: "Coach A", "Coach B", etc.

  const SeatModel({
    required this.id,
    required this.seatNumber,
    required this.row,
    required this.column,
    this.status = SeatStatus.available,
    this.type = SeatType.standard,
    required this.price,
    this.carriageOrCoach,
  });

  bool get isAvailable => status == SeatStatus.available;
  bool get isOccupied => status == SeatStatus.occupied;
  bool get isSelected => status == SeatStatus.selected;

  SeatModel copyWith({
    String? id,
    String? seatNumber,
    int? row,
    int? column,
    SeatStatus? status,
    SeatType? type,
    double? price,
    String? carriageOrCoach,
  }) {
    return SeatModel(
      id: id ?? this.id,
      seatNumber: seatNumber ?? this.seatNumber,
      row: row ?? this.row,
      column: column ?? this.column,
      status: status ?? this.status,
      type: type ?? this.type,
      price: price ?? this.price,
      carriageOrCoach: carriageOrCoach ?? this.carriageOrCoach,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'seatNumber': seatNumber,
      'row': row,
      'column': column,
      'status': status.name,
      'type': type.name,
      'price': price,
      'carriageOrCoach': carriageOrCoach,
    };
  }

  factory SeatModel.fromJson(Map<String, dynamic> json) {
    return SeatModel(
      id: json['id'] as String,
      seatNumber: json['seatNumber'] as String,
      row: json['row'] as int,
      column: json['column'] as int,
      status: SeatStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => SeatStatus.available,
      ),
      type: SeatType.values.firstWhere(
        (e) => e.name == json['type'],
        orElse: () => SeatType.standard,
      ),
      price: (json['price'] as num).toDouble(),
      carriageOrCoach: json['carriageOrCoach'] as String?,
    );
  }
}
