import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';

class CustomTextHeading extends StatelessWidget {
  final ColorScheme colorScheme;
  final Alignment textAlignment;
  final String labelText;
  const CustomTextHeading({
    super.key,
    required this.colorScheme,
    required this.textAlignment,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: textAlignment,
      child: Text(
        labelText,
        style: TextStyle(
          fontFamily: 'PoppinsMedium',
          color: colorScheme.primary,
          fontSize: screenWidth * 0.05,
        ),
      ),
    );
  }
}
