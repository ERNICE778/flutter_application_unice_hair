class Appointment {
  final String id;
  final String serviceId;
  final String stylistId;
  final DateTime dateTime;

  const Appointment({
    required this.id,
    required this.serviceId,
    required this.stylistId,
    required this.dateTime,
  });

  Appointment copyWith({String? stylistId, DateTime? dateTime}) {
    return Appointment(
      id: id,
      serviceId: serviceId,
      stylistId: stylistId ?? this.stylistId,
      dateTime: dateTime ?? this.dateTime,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'serviceId': serviceId,
        'stylistId': stylistId,
        'dateTime': dateTime.toIso8601String(),
      };

  factory Appointment.fromJson(Map<String, dynamic> json) => Appointment(
        id: json['id'],
        serviceId: json['serviceId'],
        stylistId: json['stylistId'],
        dateTime: DateTime.parse(json['dateTime']),
      );
}