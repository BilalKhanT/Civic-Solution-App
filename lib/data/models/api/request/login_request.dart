class LoginRequest {
  final String cnicNumber;
  final String password;
  final String deviceId;

  const LoginRequest({
    required this.cnicNumber,
    required this.password,
    required this.deviceId,
  });

  Map<String, dynamic> toJson() {
    return {
      'cnicNumber': cnicNumber,
      'password': password,
      'deviceId': deviceId,
    };
  }
}
