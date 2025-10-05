import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';

class CustomCameraPreview extends StatelessWidget {
  final CameraController camera;
  const CustomCameraPreview({super.key, required this.camera});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: SizedBox(
          height: screenHeight * 0.81,
          width: screenWidth,
          child: AspectRatio(
            aspectRatio: camera.value.aspectRatio,
            child: CameraPreview(camera),
          ),
        ),
      ),
    );
  }
}
