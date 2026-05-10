import 'package:camera/camera.dart';

class ComplaintUiModel {
  final String id;
  final String category;
  final String description;
  final String date;
  final List<XFile> totalImages;
  final String image;

  ComplaintUiModel({
    required this.id,
    required this.category,
    required this.description,
    required this.date,
    required this.totalImages,
    required this.image,
  });
}
