class VerifyOtpRequest {
  final String cnicNumber;
  final String code;
  final String requestId;

  const VerifyOtpRequest({
    required this.cnicNumber,
    required this.code,
    required this.requestId,
  });

  Map<String, dynamic> toJson() {
    return {
      'cnicNumber': cnicNumber,
      'code': code,
      'requestId': requestId,
    };
  }
}
