class SetProfileRequest {
  final String email;
  final String password;
  final String phoneNumber;
  final String deviceID;

  const SetProfileRequest({
    required this.email,
    required this.password,
    required this.phoneNumber,
    required this.deviceID,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'deviceID': deviceID,
      'phoneNumber': phoneNumber,
    };
  }
}
