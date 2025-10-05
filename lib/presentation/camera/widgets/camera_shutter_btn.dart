import 'package:civic_solution_mobile/logic/camera/camera_cubit.dart';
import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';

class CameraShutterButton extends StatelessWidget {
  final CameraCubit cubit;
  const CameraShutterButton({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: InkWell(
        onTap: () {
          cubit.takePicture();
        },
        child: Container(
          width: screenHeight * 0.09,
          height: screenHeight * 0.09,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 4),
          ),
          child: Padding(
            padding: const EdgeInsets.all(4),
            child: Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
