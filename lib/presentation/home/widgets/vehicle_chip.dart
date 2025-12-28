import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';

class VehicleChip extends StatelessWidget {
  final ColorScheme colorScheme;
  final String image;
  final String title;
  final bool isSelected;
  final Function() onPress;
  const VehicleChip({
    super.key,
    required this.colorScheme,
    required this.image,
    required this.title,
    required this.onPress,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary : colorScheme.scrim,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(color: colorScheme.primary, width: 1)
              : Border.all(color: colorScheme.shadow, width: 1),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.01,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Transform.translate(
                offset: Offset(0, -screenWidth * 0.004),
                child: Text(
                  image,
                  style: TextStyle(fontSize: screenWidth * 0.035),
                ),
              ),
              SizedBox(width: screenWidth * 0.02),
              Text(
                title,
                style: TextStyle(
                  fontFamily: 'InterMedium',
                  color: isSelected ? colorScheme.scrim : colorScheme.primary,
                  fontSize: screenWidth * 0.035,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
