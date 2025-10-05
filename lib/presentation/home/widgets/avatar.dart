import 'package:flutter/material.dart';

import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';

class Avatar extends StatelessWidget {
  final String path;
  const Avatar({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardColorPrimarySub,
        borderRadius: BorderRadius.circular(100.0),
      ),
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.015),
        child: Image.asset(
          path,
          width: screenWidth * 0.07,
          height: screenWidth * 0.07,
        ),
      ),
    );
  }
}
