import 'dart:io';

class MediaUploadRequest {
  final File imageFile;
  final String folder;

  const MediaUploadRequest({
    required this.imageFile,
    required this.folder,
  });

  Map<String, String> get fields => {
    'folder': folder,
  };

  File get file => imageFile;
}
