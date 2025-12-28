import 'package:civic_solution_mobile/logic/home/add_visitor_cubit.dart';
import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';
import 'category_card.dart';

class CategoryGrid extends StatelessWidget {
  final ColorScheme colorScheme;
  final AddVisitorCubit cubit;
  const CategoryGrid({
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
                title: 'Food\nDelivery',
                description: '(foodpanda,\ncareem food,\nrestaurants)',
                imagePath: 'assets/images/food-delivery.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeVisitorType('Food Delivery'),
              ),
            ),
            SizedBox(width: screenWidth * 0.015), // Gap between cards
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Personal\nGuests',
                description: '(family &\nfriends)\n',
                imagePath: 'assets/images/personal-guest.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeVisitorType('Personal Guests'),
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
                title: 'Home\nStaff',
                description: '(servants,\nmaids, cooks,\nnannies)',
                imagePath: 'assets/images/home-staff.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeVisitorType('Home Staff'),
              ),
            ),
            SizedBox(width: screenWidth * 0.015), // Gap between cards
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Ride\nPickup',
                description: '(careem,\nindrive,\nyango)',
                imagePath: 'assets/images/ride-pickup.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeVisitorType('Ride Pickup'),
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
                title: 'Site\nLabour',
                description: '(construction,\nelectrician,\nplumber)',
                imagePath: 'assets/images/site-labour.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeVisitorType('Site Labour'),
              ),
            ),
            SizedBox(width: screenWidth * 0.015),
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Home\nRepairs',
                description: '(electrician,\nplumber,\nAC tech)',
                imagePath: 'assets/images/home-repair.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeVisitorType('Home Repairs'),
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
                title: 'Parcel\nDelivery',
                description: '(courier,\ndaraz,\npackages)',
                imagePath: 'assets/images/parcel-delivery.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeVisitorType('Parcel Delivery'),
              ),
            ),
            SizedBox(width: screenWidth * 0.015),
            Expanded(
              child: CategoryCard(
                colorScheme: colorScheme,
                title: 'Service\nVisits',
                description: '(tutor,\nbeautician,\ncar wash)',
                imagePath: 'assets/images/service-visits.png',
                color: AppColors.categoryCardColor,
                onPress: () => cubit.changeVisitorType('Service Visits'),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
