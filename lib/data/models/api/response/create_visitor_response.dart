class CreateVisitorResponse {
  final bool success;
  final String? message;
  final Visitor? data;

  CreateVisitorResponse({required this.success, this.message, this.data});

  factory CreateVisitorResponse.fromJson(Map<String, dynamic> json) {
    return CreateVisitorResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      data: Visitor.fromJson(json['data'] as Map<String, dynamic>),
    );
  }
}

class Visitor {
  final String id;
  final String visitorName;
  final String vehicleType;
  final String visitorType;
  final String licensePlate;
  final String date;
  final String entryCode;

  Visitor({
    required this.id,
    required this.visitorName,
    required this.vehicleType,
    required this.visitorType,
    required this.licensePlate,
    required this.date,
    required this.entryCode,
  });

  factory Visitor.fromJson(Map<String, dynamic> json) {
    return Visitor(
      id: (json['_id'] ?? json['id'] ?? '') as String,
      visitorName: json['visitorName'] as String,
      vehicleType: json['vehicleType'] as String,
      visitorType: json['visitorType'] as String,
      date: json['date'] as String,
      licensePlate: json['licensePlate'] as String,
      entryCode: json['entryCode'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'visitorName': visitorName,
      'vehicleType': vehicleType,
      'visitorType': visitorType,
      'licensePlate': licensePlate,
    };
  }
}
