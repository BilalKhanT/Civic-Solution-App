import 'package:civic_solution_mobile/config/route/route_names.dart';
import 'package:civic_solution_mobile/presentation/home/widgets/rounded_service.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../config/global/app_global.dart';
import '../../../config/utils/app_colors.dart';
import 'avatar.dart';

class ServicesGrid extends StatelessWidget {
  final ColorScheme colorScheme;
  const ServicesGrid({super.key, required this.colorScheme});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: screenHeight * 0.35,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Expanded(
            flex: 21,
            child: InkWell(
              onTap: () => context.push(RouteNames.visitorRoute),
              child: Container(
                decoration: BoxDecoration(
                  color: AppColors.cardColorPrimary,
                  borderRadius: BorderRadius.circular(23.0),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04,
                    vertical: screenHeight * 0.02,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.cardColorPrimarySub,
                          borderRadius: BorderRadius.circular(30.0),
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: screenWidth * 0.04,
                            vertical: screenHeight * 0.005,
                          ),
                          child: Text(
                            'Visitor',
                            style: TextStyle(
                              fontFamily: 'PoppinsRegular',
                              color: colorScheme.secondary,
                              fontSize: screenWidth * 0.035,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      Text(
                        'Guest Entry',
                        style: TextStyle(
                          fontFamily: 'PoppinsRegular',
                          color: colorScheme.primary,
                          fontSize: screenWidth * 0.055,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      Text(
                        'Register and track visitors with digital check-in.',
                        style: TextStyle(
                          fontFamily: 'PoppinsRegular',
                          color: colorScheme.secondary,
                          fontSize: screenWidth * 0.035,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.08),
                      Row(
                        children: <Widget>[
                          Avatar(path: 'assets/images/avatar_2.png'),
                          SizedBox(width: screenWidth * 0.02),
                          Avatar(path: 'assets/images/avatar_1.png'),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const Spacer(flex: 1),
          Expanded(
            flex: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(
                  flex: 26,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardColorSecondary,
                      borderRadius: BorderRadius.circular(23.0),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.04,
                        vertical: screenHeight * 0.02,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            decoration: BoxDecoration(
                              color: AppColors.cardColorSecondarySub,
                              borderRadius: BorderRadius.circular(30.0),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.04,
                                vertical: screenHeight * 0.005,
                              ),
                              child: Text(
                                'Complaint',
                                style: TextStyle(
                                  fontFamily: 'PoppinsRegular',
                                  color: colorScheme.secondary,
                                  fontSize: screenWidth * 0.035,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.03),
                          Text(
                            'Complaints',
                            style: TextStyle(
                              fontFamily: 'PoppinsRegular',
                              color: colorScheme.primary,
                              fontSize: screenWidth * 0.055,
                            ),
                          ),
                          SizedBox(height: screenHeight * 0.01),
                          Text(
                            'Submit & track complaints.',
                            style: TextStyle(
                              fontFamily: 'PoppinsRegular',
                              color: colorScheme.secondary,
                              fontSize: screenWidth * 0.035,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const Spacer(flex: 1),
                Expanded(
                  flex: 13,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardColorTertiary,
                      borderRadius: BorderRadius.circular(23.0),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                          RoundedService(
                            colorScheme: colorScheme,
                            svgPath: 'assets/svgs/complaints.svg',
                          ),
                          RoundedService(
                            colorScheme: colorScheme,
                            svgPath: 'assets/svgs/water.svg',
                          ),
                          RoundedService(
                            colorScheme: colorScheme,
                            svgPath: 'assets/svgs/sports.svg',
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
