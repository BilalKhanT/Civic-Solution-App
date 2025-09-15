class CnicCheckRequest {
  final String cnicNumber;

  const CnicCheckRequest({required this.cnicNumber});

  Map<String, dynamic> toJson() {
    return {'cnicNumber': cnicNumber};
  }
}
