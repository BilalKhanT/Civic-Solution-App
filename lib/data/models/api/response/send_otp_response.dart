class SendOtpResponse {
  final bool success;
  final String? message;
  final String? requestId;
  final String? contactMethod;
  final String? contactValue;

  const SendOtpResponse({
    required this.success,
    this.message,
    this.requestId,
    this.contactMethod,
    this.contactValue,
  });

  factory SendOtpResponse.fromJson(Map<String, dynamic> json) {
    return SendOtpResponse(
      success: json['success'] ?? false,
      message: json['message'],
      requestId: json['requestId'],
      contactMethod: json['contactMethod'],
      contactValue: json['contactValue'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'requestId': requestId,
      'contactMethod': contactMethod,
      'contactValue': contactValue,
    };
  }
}
