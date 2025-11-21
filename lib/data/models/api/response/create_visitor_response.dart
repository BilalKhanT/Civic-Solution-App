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
  final String residentId;
  final String visitorName;
  final String vehicleType;
  final String visitorType;
  final String licensePlate;
  final String entryCode;
  final String? residentName;
  final String? houseNumber;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Visitor({
    required this.id,
    required this.residentId,
    required this.visitorName,
    required this.vehicleType,
    required this.visitorType,
    required this.licensePlate,
    required this.entryCode,
    this.residentName,
    this.houseNumber,
    this.createdAt,
    this.updatedAt,
  });

  factory Visitor.fromJson(Map<String, dynamic> json) {
    return Visitor(
      id: (json['_id'] ?? json['id'] ?? '') as String,
      residentId: json['residentId'] as String,
      visitorName: json['visitorName'] as String,
      vehicleType: json['vehicleType'] as String,
      visitorType: json['visitorType'] as String,
      licensePlate: json['licensePlate'] as String,
      entryCode: json['entryCode'] as String,
      residentName: json['residentName'] as String?,
      houseNumber: json['houseNumber'] as String?,
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'])
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'])
          : null,
    );
  }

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
