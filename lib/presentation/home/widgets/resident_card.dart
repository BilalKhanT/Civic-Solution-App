import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';
import '../../widgets/animated_gradient_bubbles.dart';
import '../../widgets/cstm_text_heading.dart';
import '../../widgets/cstm_text_sub_heading.dart';

class ResidentCard extends StatelessWidget {
  final ColorScheme colorScheme;
  final String role;
  final String name;
  final String house;
  final String date;
  const ResidentCard({
    super.key,
    required this.colorScheme,
    required this.role,
    required this.name,
    required this.house,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20.0),
      child: Stack(
        children: <Widget>[
          Container(
            height: screenHeight * 0.25,
            width: screenWidth,
            color: colorScheme.primaryContainer,
          ),
          Positioned.fill(
            child: Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                width: screenWidth * 0.36,
                height: double.infinity,
                child: const AnimatedGradientBubbles(),
              ),
            ),
          ),
          SizedBox(
            height: screenHeight * 0.25,
            width: screenWidth,
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04,
                vertical: screenHeight * 0.02,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextSubHeading(
                    colorScheme: colorScheme,
                    textAlignment: Alignment.centerLeft,
                    labelText: 'Resident Card',
                  ),
                  SizedBox(height: screenHeight * 0.01),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardColorPrimary,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.04,
                        vertical: screenHeight * 0.005,
                      ),
                      child: Text(
                        role,
                        style: TextStyle(
                          fontFamily: 'PoppinsMedium',
                          color: colorScheme.primary,
                          fontSize: screenWidth * 0.032,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  CustomTextHeading(
                    colorScheme: colorScheme,
                    textAlignment: Alignment.centerLeft,
                    labelText: name,
                  ),
                  CustomTextSubHeading(
                    colorScheme: colorScheme,
                    textAlignment: Alignment.centerLeft,
                    labelText: house,
                  ),
                  SizedBox(height: screenHeight * 0.03),
                  CustomTextSubHeading(
                    colorScheme: colorScheme,
                    textAlignment: Alignment.centerLeft,
                    labelText: date,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
