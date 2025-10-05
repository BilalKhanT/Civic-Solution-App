import 'package:civic_solution_mobile/config/global/app_global.dart';
import 'package:civic_solution_mobile/config/local/preferences/secure_preferences.dart';
import 'package:civic_solution_mobile/config/utils/app_utils.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/home_top_bar.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/resident_card.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/services_grid.dart';
import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
          child: Column(
            children: <Widget>[
              HomeTopBar(
                colorScheme: colorScheme,
                userName: SecurePreferences.instance.getUserName(),
              ),
              SizedBox(height: screenHeight * 0.03),
              ResidentCard(
                colorScheme: colorScheme,
                role: SecurePreferences.instance.roleCached,
                name: SecurePreferences.instance.userNameCached,
                house: SecurePreferences.instance.houseCached,
                date: AppUtils.formatDate(
                  SecurePreferences.instance.cardDateCached,
                ),
              ),
              SizedBox(height: screenHeight * 0.035),
              Align(
                alignment: AlignmentGeometry.centerLeft,
                child: Text(
                  'Our Services',
                  style: TextStyle(
                    fontFamily: 'PoppinsMedium',
                    color: colorScheme.primary,
                    fontSize: screenWidth * 0.055,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.025),
              ServicesGrid(colorScheme: colorScheme),
            ],
          ),
        ),
      ),
    );
  }
}
