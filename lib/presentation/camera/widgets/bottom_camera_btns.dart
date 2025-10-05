import 'package:civic_solution_mobile/logic/camera/camera_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:image_picker/image_picker.dart';
import '../../../config/global/app_global.dart';

class BottomCameraButtons extends StatelessWidget {
  final CameraCubit cubit;
  const BottomCameraButtons({super.key, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: screenWidth * 0.06,
        right: screenWidth * 0.06,
        bottom: screenHeight * 0.03,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          InkWell(
            onTap: () => cubit.pickImageFromGallery(),
            child: SvgPicture.asset(
              'assets/svgs/gallery.svg',
              // ignore: deprecated_member_use
              color: Colors.white,
              height: screenHeight * 0.04,
              width: screenHeight * 0.04,
            ),
          ),
          InkWell(
            onTap: () => cubit.switchCamera(),
            child: SvgPicture.asset(
              'assets/svgs/camera_toggle.svg',
              // ignore: deprecated_member_use
              color: Colors.white,
              height: screenHeight * 0.04,
              width: screenHeight * 0.04,
            ),
          ),
        ],
      ),
    );
  }
}
