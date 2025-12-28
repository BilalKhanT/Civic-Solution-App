import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';
import '../../../logic/complaint/add_complaint_cubit.dart';
import 'category_card.dart';

class ComplaintCategoryGrid extends StatelessWidget {
  final ColorScheme colorScheme;
  final AddComplaintCubit cubit;
  const ComplaintCategoryGrid({
    super.key,
    required this.colorScheme,
    required this.cubit,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Water\nSupply',
                description: '(no water,\nlow pressure,\nleakage)',
                imagePath: 'assets/images/food-delivery.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeComplaintType('Water Supply'),
              ),
            ),
            SizedBox(width: screenWidth * 0.015), // Gap between cards
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Electricity\nIssue',
                description: '(power outage,\nfluctuation,\nmeter)',
                imagePath: 'assets/images/personal-guest.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeComplaintType('Electricity Issue'),
              ),
            ),
          ],
        ),
        SizedBox(height: screenHeight * 0.005),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Security\nConcern',
                description: '(guards,\nentry issue,\nsafety)',
                imagePath: 'assets/images/home-staff.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeComplaintType('Security Concern'),
              ),
            ),
            SizedBox(width: screenWidth * 0.015),
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Noise\nComplaint',
                description: '(loud music,\nconstruction)\n',
                imagePath: 'assets/images/ride-pickup.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeComplaintType('Noise Complaint'),
              ),
            ),
          ],
        ),
        SizedBox(height: screenHeight * 0.005),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Cleanliness\nIssue',
                description: '(garbage,\nstreets,\ndrainage)',
                imagePath: 'assets/images/site-labour.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeComplaintType('Cleanliness Issue'),
              ),
            ),
            SizedBox(width: screenWidth * 0.015),
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Common\nRepairs',
                description: '(roads,\nstreet lights,\nparks)',
                imagePath: 'assets/images/home-repair.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeComplaintType('Maintenance'),
              ),
            ),
          ],
        ),
        SizedBox(height: screenHeight * 0.005),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Parking\nIssue',
                description: '(illegal parking,\nblocked way)\n',
                imagePath: 'assets/images/parcel-delivery.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeComplaintType('Parking Issue'),
              ),
            ),
            SizedBox(width: screenWidth * 0.015),
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Other\nIssues',
                description: '(any other\nproblem)\n',
                imagePath: 'assets/images/service-visits.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeComplaintType('Other Issues'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
