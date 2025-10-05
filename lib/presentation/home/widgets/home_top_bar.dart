import 'package:civic_solution_mobile/config/route/route_names.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../../config/global/app_global.dart';

class HomeTopBar extends StatelessWidget {
  final ColorScheme colorScheme;
  final String userName;
  const HomeTopBar({
    super.key,
    required this.userName,
    required this.colorScheme,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: screenHeight * 0.01),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Row(
            children: <Widget>[
              Container(
                width: screenHeight * 0.055,
                height: screenHeight * 0.055,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  shape: BoxShape.circle,
                ),
              ),
              SizedBox(width: screenWidth * 0.02),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    'Hello,',
                    style: TextStyle(
                      fontFamily: 'PoppinsRegular',
                      color: colorScheme.secondary,
                      fontSize: screenWidth * 0.03,
                    ),
                  ),
                  Text(
                    userName,
                    style: TextStyle(
                      fontFamily: 'PoppinsMedium',
                      color: colorScheme.primary,
                      fontSize: screenWidth * 0.032,
                    ),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: <Widget>[
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.0),
                  color: colorScheme.primaryContainer,
                ),
                child: Padding(
                  padding: EdgeInsets.all(screenWidth * 0.033),
                  child: SvgPicture.asset(
                    'assets/svgs/search.svg',
                    // ignore: deprecated_member_use
                    color: colorScheme.primary,
                    height: screenWidth * 0.055,
                    width: screenWidth * 0.055,
                  ),
                ),
              ),
              SizedBox(width: screenWidth * 0.02),
              InkWell(
                onTap: () => context.push(RouteNames.loginRoute),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.0),
                    color: colorScheme.primaryContainer,
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(screenWidth * 0.03),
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
          ),
        ],
      ),
    );
  }
}
