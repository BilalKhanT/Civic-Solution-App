class ResetPasswordRequest {
  final String cnicNumber;
  final String newPassword;
  final String requestId;

  const ResetPasswordRequest({
    required this.cnicNumber,
    required this.newPassword,
    required this.requestId,
  });

  Map<String, dynamic> toJson() {
    return {
      'cnicNumber': cnicNumber,
      'newPassword': newPassword,
      'requestId': requestId,
    };
  }
}
