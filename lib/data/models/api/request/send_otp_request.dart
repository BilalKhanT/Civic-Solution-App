class SendOtpRequest {
  final String cnicNumber;

  const SendOtpRequest({required this.cnicNumber});

  Map<String, dynamic> toJson() {
    return {'cnicNumber': cnicNumber};
  }
}
