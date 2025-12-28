import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';

class ServiceCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final Color bgColor;
  final String imagePath;
  final String text;
  final bool isAvailable;
  final Function() onPress;

  const ServiceCard({
    super.key,
    required this.colorScheme,
    required this.bgColor,
    required this.imagePath,
    required this.text,
    required this.isAvailable,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Stack(
        children: <Widget>[
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              ImageFiltered(
                imageFilter: isAvailable
                    ? ImageFilter.blur(sigmaX: 0, sigmaY: 0)
                    : ImageFilter.blur(sigmaX: 1, sigmaY: 1),
                child: Container(
                  padding: EdgeInsets.all(screenWidth * 0.03),
                  decoration: BoxDecoration(
                    color: isAvailable
                        ? bgColor
                        : bgColor.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(100.0),
                  ),
                  child: Image.asset(imagePath, width: screenWidth * 0.13),
                ),
              ),
              SizedBox(height: screenHeight * 0.015),
              Text(
                text,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'InterSemiBold',
                  color: isAvailable
                      ? colorScheme.primary
                      : colorScheme.secondary,
                  fontSize: screenWidth * 0.028,
                  height: 1.2,
                ),
              ),
            ],
          ),
          if (!isAvailable)
            Positioned(
              top: screenWidth * 0.07,
              left: 0,
              right: 0,
              child: Center(
                child: Text(
                  'Launching\nsoon',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'InterBold',
                    color: colorScheme.primary,
                    fontSize: screenWidth * 0.028,
                    height: 1.2,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
