import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';

class CustomScreenTitle extends StatelessWidget {
  final ColorScheme colorScheme;
  final String labelText;
  const CustomScreenTitle({
    super.key,
    required this.colorScheme,
    required this.labelText,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      labelText,
      style: TextStyle(
        fontFamily: 'PoppinsMedium',
        color: colorScheme.primary,
        fontSize: screenWidth * 0.038,
      ),
    );
  }
}
