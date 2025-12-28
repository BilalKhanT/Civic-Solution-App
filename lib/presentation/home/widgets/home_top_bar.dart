import 'package:civic_solution_mobile/config/route/route_names.dart';
import 'package:civic_solution_mobile/data/models/ui/home_ui_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../config/global/app_global.dart';

class HomeTopBar extends StatelessWidget {
  final ColorScheme colorScheme;
  final HomeUiModel data;
  const HomeTopBar({super.key, required this.colorScheme, required this.data});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              data.homeCode,
              style: TextStyle(
                fontFamily: 'InterBold',
                color: colorScheme.primary,
                fontSize: screenWidth * 0.06,
                height: 1.0,
              ),
            ),
            Text(
              data.homeNumber,
              style: TextStyle(
                fontFamily: 'InterBold',
                color: colorScheme.primary,
                fontSize: screenWidth * 0.06,
                height: 1.0,
              ),
            ),
            SizedBox(height: screenHeight * 0.005),
            Text(
              'Street ${data.street}',
              style: TextStyle(
                fontFamily: 'InterRegular',
                color: colorScheme.secondary,
                fontSize: screenWidth * 0.03,
              ),
            ),
            Text(
              data.society,
              style: TextStyle(
                fontFamily: 'InterRegular',
                color: colorScheme.secondary,
                fontSize: screenWidth * 0.03,
                height: 1.0,
              ),
            ),
          ],
        ),
        InkWell(
          onTap: () => context.push(RouteNames.loginRoute),
          child: Container(
            margin: EdgeInsets.only(top: screenHeight * 0.01),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100.0),
              color: colorScheme.scrim,
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04,
                vertical: screenHeight * 0.015,
              ),
              child: SvgPicture.asset(
                'assets/svgs/notification.svg',
                // ignore: deprecated_member_use
                color: colorScheme.primary,
                height: screenWidth * 0.06,
                width: screenWidth * 0.06,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
