import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';

class ComplaintStatusTile extends StatelessWidget {
  final ColorScheme colorScheme;
  final String status;
  const ComplaintStatusTile({
    super.key,
    required this.colorScheme,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Status',
          style: TextStyle(
            fontFamily: 'InterSemiBold',
            color: AppColors.visitorCardGreyColor,
            fontSize: screenWidth * 0.035,
          ),
        ),
        Container(
          decoration: BoxDecoration(
            color: AppColors.yellowColor,
            borderRadius: BorderRadius.circular(5),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.02,
              vertical: screenHeight * 0.001,
            ),
            child: Text(
              status,
              style: TextStyle(
                fontFamily: 'InterSemiBold',
                color: colorScheme.secondary,
                fontSize: screenWidth * 0.035,
              ),
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              textAlign: TextAlign.end,
            ),
          ),
        ),
      ],
    );
  }
}
