class PassengerModel {
  final String fullName;
  final String phoneNumber;
  final String email;
  final String seatNumber;
  final String? idType; // "National ID", "Voter's Card", "Passport"
  final String? idNumber;

  const PassengerModel({
    required this.fullName,
    required this.phoneNumber,
    required this.email,
    required this.seatNumber,
    this.idType,
    this.idNumber,
  });

  PassengerModel copyWith({
    String? fullName,
    String? phoneNumber,
    String? email,
    String? seatNumber,
    String? idType,
    String? idNumber,
  }) {
    return PassengerModel(
      fullName: fullName ?? this.fullName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      seatNumber: seatNumber ?? this.seatNumber,
      idType: idType ?? this.idType,
      idNumber: idNumber ?? this.idNumber,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'email': email,
      'seatNumber': seatNumber,
      'idType': idType,
      'idNumber': idNumber,
    };
  }

  factory PassengerModel.fromJson(Map<String, dynamic> json) {
    return PassengerModel(
      fullName: json['fullName'] as String,
      phoneNumber: json['phoneNumber'] as String,
      email: json['email'] as String,
      seatNumber: json['seatNumber'] as String,
      idType: json['idType'] as String?,
      idNumber: json['idNumber'] as String?,
    );
  }
}
