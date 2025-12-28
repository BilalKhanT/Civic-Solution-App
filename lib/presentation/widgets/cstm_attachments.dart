import 'dart:io';
import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/logic/camera/camera_cubit.dart';
import 'package:civic_solution_mobile/logic/camera/camera_state.dart';
import 'package:civic_solution_mobile/logic/complaint/add_complaint_cubit.dart';
import 'package:civic_solution_mobile/logic/complaint/add_complaint_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../config/route/route_names.dart';
import 'cstm_text_label.dart';

class CustomAttachments extends StatelessWidget {
  final ColorScheme colorScheme;
  final AddComplaintCubit cubit;
  final int maxAttachments;

  const CustomAttachments({
    super.key,
    required this.colorScheme,
    required this.cubit,
    this.maxAttachments = 3,
  });

  Future<void> _navigateToCamera(BuildContext context) async {
    context.read<CameraCubit>().initializeCamera(false);
    if (context.mounted) {
      await context.push(RouteNames.cameraRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CameraCubit, CameraState>(
      listener: (context, cameraState) {
        if (cameraState is CameraSuccess) {
          final cameraCubit = context.read<CameraCubit>();
          if (cameraCubit.image != null &&
              cubit.attachments.length < maxAttachments) {
            final updatedImages = List<XFile>.from(cubit.attachments)
              ..add(cameraCubit.image!);
            cubit.updateAttachments(updatedImages);
            // Clear the camera cubit image after adding to prevent reuse
            cameraCubit.clearCapturedImage();
          }
        }
      },
      child: BlocBuilder<AddComplaintCubit, AddComplaintState>(
        bloc: cubit,
        builder: (context, state) {
          return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextLabel(
              colorScheme: colorScheme,
              textAlignment: Alignment.centerLeft,
              labelText: 'Attachments',
            ),
            SizedBox(height: screenHeight * 0.015),
            Row(
              children: [
                // Add Photo Button with dashed border
                if (cubit.attachments.length < maxAttachments)
                  GestureDetector(
                    onTap: () => _navigateToCamera(context),
                    child: Container(
                      width: screenWidth * 0.25,
                      height: screenWidth * 0.25,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: Colors.transparent,
                      ),
                      child: CustomPaint(
                        painter: DashedBorderPainter(
                          color: colorScheme.secondary.withValues(alpha: 0.3),
                          strokeWidth: 1.5,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.add_photo_alternate_outlined,
                              color: colorScheme.secondary,
                              size: screenWidth * 0.08,
                            ),
                            SizedBox(height: screenHeight * 0.01),
                            Text(
                              'Add Photo',
                              style: TextStyle(
                                fontFamily: 'InterRegular',
                                color: colorScheme.secondary,
                                fontSize: screenWidth * 0.03,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                // Image Thumbnails
                ...cubit.attachments.asMap().entries.map((entry) {
                  final index = entry.key;
                  final image = entry.value;
                  return Padding(
                    padding: EdgeInsets.only(left: screenWidth * 0.04),
                    child: Stack(
                      children: [
                        Container(
                          width: screenWidth * 0.25,
                          height: screenWidth * 0.25,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: colorScheme.shadow,
                              width: 1,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Image.file(
                              File(image.path),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: GestureDetector(
                            onTap: () {
                              final updatedImages = List<XFile>.from(
                                cubit.attachments,
                              )..removeAt(index);
                              cubit.updateAttachments(updatedImages);
                            },
                            child: Container(
                              width: screenWidth * 0.06,
                              height: screenWidth * 0.06,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                Icons.close,
                                color: Colors.white,
                                size: screenWidth * 0.04,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ],
        );
        },
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashSpace;

  DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.0,
    this.dashWidth = 5.0,
    this.dashSpace = 3.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final borderRadius = BorderRadius.circular(10);
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    final path = Path()
      ..addRRect(borderRadius.resolve(TextDirection.ltr).toRRect(rect));

    drawDashedPath(canvas, path, paint);
  }

  void drawDashedPath(Canvas canvas, Path path, Paint paint) {
    final pathMetrics = path.computeMetrics();
    for (final pathMetric in pathMetrics) {
      double distance = 0.0;
      while (distance < pathMetric.length) {
        final extractPath = pathMetric.extractPath(
          distance,
          distance + dashWidth > pathMetric.length
              ? pathMetric.length
              : distance + dashWidth,
        );
        canvas.drawPath(extractPath, paint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(DashedBorderPainter oldDelegate) {
    return oldDelegate.color != color ||
        oldDelegate.strokeWidth != strokeWidth ||
        oldDelegate.dashWidth != dashWidth ||
        oldDelegate.dashSpace != dashSpace;
  }
}
