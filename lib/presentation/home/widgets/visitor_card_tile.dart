import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';

class VisitorCardTile extends StatelessWidget {
  final ColorScheme colorScheme;
  final String title;
  final String value;
  const VisitorCardTile({super.key, required this.title, required this.value, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontFamily: 'InterSemiBold',
            color: AppColors.visitorCardGreyColor,
            fontSize: screenWidth * 0.035,
          ),
        ),
        Flexible(
          child: Text(
            value,
            style: TextStyle(
              fontFamily: 'InterSemiBold',
              color: colorScheme.primary,
              fontSize: screenWidth * 0.035,
            ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}
