import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';

class WelcomeText extends StatelessWidget {
  final ColorScheme colorScheme;
  const WelcomeText({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(
          left: screenWidth * 0.04,
          right: screenWidth * 0.37,
        ),
        child: Text(
          'Welcome Back! Glad to see you again',
          style: TextStyle(
            fontFamily: 'PoppinsMedium',
            fontSize: screenWidth * 0.05,
            color: colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
