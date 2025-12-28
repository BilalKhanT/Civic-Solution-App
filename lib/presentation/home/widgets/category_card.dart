import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';

class CategoryCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final String title;
  final String description;
  final String imagePath;
  final Color color;
  final Function() onPress;
  const CategoryCard({
    super.key,
    required this.colorScheme,
    required this.title,
    required this.description,
    required this.imagePath,
    required this.color,
    required this.onPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPress,
      child: Container(
        padding: EdgeInsets.all(screenWidth * 0.045),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(40),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: TextStyle(
                    fontFamily: 'InterSemiBold',
                    color: colorScheme.primary,
                    fontSize: screenWidth * 0.04,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: screenHeight * 0.02),
                Text(
                  description,
                  style: TextStyle(
                    fontFamily: 'InterSemiBold',
                    color: colorScheme.secondary,
                    fontSize: screenWidth * 0.03,
                    height: 1.2,
                  ),
                ),
              ],
            ),
            Image.asset(
              imagePath,
              width: screenWidth * 0.14,
              fit: BoxFit.fitWidth,
            ),
          ],
        ),
      ),
    );
  }
}
