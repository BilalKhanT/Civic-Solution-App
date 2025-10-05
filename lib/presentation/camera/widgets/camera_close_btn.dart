import 'package:civic_solution_mobile/logic/camera/camera_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../config/global/app_global.dart';

class CameraCloseButton extends StatelessWidget {
  final CameraCubit cubit;
  const CameraCloseButton({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: screenWidth * 0.04,
        top: screenHeight * 0.01,
      ),
      child: InkWell(
        onTap: () async {
          await cubit.dispose();
          if (context.mounted) {
            context.pop();
          }
        },
        child: SvgPicture.asset(
          'assets/svgs/cancel.svg',
          // ignore: deprecated_member_use
          color: Colors.white,
          height: screenHeight * 0.04,
          width: screenHeight * 0.04,
        ),
      ),
    );
  }
}
