import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';

class CustomTextLabel extends StatelessWidget {
  final ColorScheme colorScheme;
  final Alignment textAlignment;
  final String labelText;
  const CustomTextLabel({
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
          fontFamily: 'PoppinsRegular',
          color: colorScheme.primary,
          fontSize: screenWidth * 0.032,
        ),
      ),
    );
  }
}
