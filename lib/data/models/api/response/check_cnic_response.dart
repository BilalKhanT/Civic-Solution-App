class CnicCheckResponse {
  final bool success;
  final bool? exists;
  final bool? isProfileComplete;
  final String? message;

  const CnicCheckResponse({
    required this.success,
    this.exists,
    this.isProfileComplete,
    this.message,
  });

  factory CnicCheckResponse.fromJson(Map<String, dynamic> json) {
    return CnicCheckResponse(
      success: json['success'] ?? false,
      exists: json['exists'],
      isProfileComplete: json['isProfileComplete'],
      message: json['message'],
    );
  }
}
