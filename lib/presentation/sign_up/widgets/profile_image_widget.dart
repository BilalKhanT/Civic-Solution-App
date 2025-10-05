import 'dart:io';
import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/logic/camera/camera_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../config/route/route_names.dart';
import '../../../logic/camera/camera_state.dart';

class ProfileImageWidget extends StatelessWidget {
  final ColorScheme colorScheme;
  const ProfileImageWidget({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CameraCubit, CameraState>(
      builder: (context, state) {
        final cameraCubit = context.read<CameraCubit>();

        return GestureDetector(
          onTap: () {
            context.read<CameraCubit>().initializeCamera(true);
            context.push(RouteNames.cameraRoute);
          },
          child: Container(
            width: screenHeight * 0.13,
            height: screenHeight * 0.13,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.grey.shade200, width: 2),
            ),
            child: ClipOval(
              child: cameraCubit.image != null
                  ? Image.file(
                      File(cameraCubit.image!.path),
                      fit: BoxFit.cover,
                      width: screenHeight * 0.12,
                      height: screenHeight * 0.12,
                    )
                  : Container(
                      color: Colors.grey.shade100,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.camera_alt_outlined,
                            size: screenHeight * 0.04,
                            color: Colors.grey.shade400,
                          ),
                          SizedBox(height: screenHeight * 0.005),
                          Text(
                            'Add Photo',
                            style: TextStyle(
                              fontFamily: 'PoppinsRegular',
                              color: colorScheme.secondary,
                              fontSize: screenWidth * 0.03,
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
          ),
        );
      },
    );
  }
}
