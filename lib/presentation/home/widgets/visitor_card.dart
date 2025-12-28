import 'package:civic_solution_mobile/config/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:flutter_svg/svg.dart';

class VisitorCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final Color bgColor;
  final String visitorPassId;
  final String visitorName;
  final String visitorType;
  final String visitorImage;
  final Function() onPress;

  const VisitorCard({
    super.key,
    required this.colorScheme,
    required this.bgColor,
    required this.visitorPassId,
    required this.visitorName,
    required this.visitorType,
    required this.visitorImage,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(screenWidth * 0.09),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03, vertical: screenHeight * 0.015),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      'Visitor Pass ID',
                      style: TextStyle(
                        fontFamily: 'InterSemiBold',
                        color: AppColors.visitorCardGreyColor,
                        fontSize: screenWidth * 0.028,
                      ),
                    ),
                    Text(
                      visitorPassId,
                      style: TextStyle(
                        fontFamily: 'InterSemiBold',
                        color: colorScheme.primary,
                        fontSize: screenWidth * 0.032,
                      ),
                    ),
                  ],
                ),
                Container(
                  width: screenWidth * 0.13,
                  height: screenWidth * 0.13,
                  padding: EdgeInsets.all(screenWidth * 0.02),
                  decoration: BoxDecoration(
                    color: colorScheme.primaryContainer.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Image.asset(
                    visitorImage,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
            Text(
              visitorName,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: 'InterSemiBold',
                color: colorScheme.primary,
                fontSize: screenWidth * 0.042,
              ),
            ),
            Text(
              visitorType,
              style: TextStyle(
                fontFamily: 'InterSemiBold',
                color: AppColors.visitorCardGreyColor,
                fontSize: screenWidth * 0.03,
                height: 1
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  'Share Gatepass',
                  style: TextStyle(
                    fontFamily: 'InterSemiBold',
                    color: colorScheme.primary,
                    fontSize: screenWidth * 0.032,
                  ),
                ),
                GestureDetector(
                  onTap: onPress,
                  child: Container(
                    width: screenWidth * 0.1,
                    height: screenWidth * 0.1,
                    decoration: BoxDecoration(
                      color: AppColors.sendContainerColor,
                      borderRadius: BorderRadius.circular(100),
                      border: Border.all(color: AppColors.visitorCardSendBorderColor.withValues(alpha: 0.2), width: 3)
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(screenWidth * 0.023),
                      child: SvgPicture.asset('assets/svgs/send.svg'),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}