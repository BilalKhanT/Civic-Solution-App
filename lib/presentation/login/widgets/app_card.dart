import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';
import 'package:civic_solution_mobile/presentation/widgets/curved_shimmer_card.dart';

class AppCard extends StatelessWidget {
  const AppCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
      child: CurvedGradientCard(
        height: screenHeight * 0.45,
        borderRadius: BorderRadius.circular(10.0),
      ),
    );
  }
}
