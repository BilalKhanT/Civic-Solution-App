class CreateVisitorRequest {
  final String residentId;
  final String visitorName;
  final String vehicleType;
  final String visitorType;
  final String licensePlate;

  CreateVisitorRequest({
    required this.residentId,
    required this.visitorName,
    required this.vehicleType,
    required this.visitorType,
    required this.licensePlate,
  });

  Map<String, dynamic> toJson() {
    return {
      'residentId': residentId,
      'visitorName': visitorName,
      'vehicleType': vehicleType,
      'visitorType': visitorType,
      'licensePlate': licensePlate,
    };
  }
}
