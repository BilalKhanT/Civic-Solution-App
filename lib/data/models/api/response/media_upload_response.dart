class MediaUploadResponse {
  final bool success;
  final String? message;
  final String? error;
  final MediaData? data;

  const MediaUploadResponse({
    required this.success,
    this.message,
    this.error,
    this.data,
  });

  factory MediaUploadResponse.fromJson(Map<String, dynamic> json) {
    return MediaUploadResponse(
      success: json['success'] ?? false,
      message: json['message'],
      error: json['error'],
      data: json['data'] != null ? MediaData.fromJson(json['data']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'error': error,
      'data': data?.toJson(),
    };
  }
}

class MediaData {
  final String url;
  final String publicId;

  const MediaData({
    required this.url,
    required this.publicId,
  });

  factory MediaData.fromJson(Map<String, dynamic> json) {
    return MediaData(
      url: json['url'] ?? '',
      publicId: json['publicId'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'publicId': publicId,
    };
  }
}
