import 'package:civic_solution_mobile/presentation/widgets/cstm_gradient_card.dart';
import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';

class AppCard extends StatelessWidget {
  const AppCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
      child: CustomGradientCard(
        height: screenHeight * 0.45,
        borderRadius: BorderRadius.circular(10.0),
      ),
    );
  }
}
