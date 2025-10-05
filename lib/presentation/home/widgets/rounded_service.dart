import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';

class RoundedService extends StatelessWidget {
  final ColorScheme colorScheme;
  final String svgPath;
  const RoundedService({
    super.key,
    required this.colorScheme,
    required this.svgPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(100.0),
        border: Border.all(
          color: AppColors.cardColorTertiarySub,
          width: screenWidth * 0.015,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.015),
        child: SvgPicture.asset(
          svgPath,
          // ignore: deprecated_member_use
          color: AppColors.cardColorTertiarySub,
          height: screenWidth * 0.045,
          width: screenWidth * 0.045,
        ),
      ),
    );
  }
}
