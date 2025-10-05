import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../config/global/app_global.dart';

class NavBar extends StatelessWidget {
  const NavBar({required this.navigationShell, Key? key})
      : super(key: key ?? const ValueKey<String>('ScaffoldNavBar'));

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (!didPop) {
          _onTap(context, 0);
        }
      },
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        body: navigationShell,
        bottomNavigationBar: Container(
          height: screenHeight * 0.07,
          margin: EdgeInsets.only(
            left: screenWidth * 0.12,
            right: screenWidth * 0.12,
            bottom: screenHeight * 0.025,
          ),
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(50),
            boxShadow: [
              BoxShadow(
                // ignore: deprecated_member_use
                color: Colors.grey.withOpacity(0.2),
                spreadRadius: 1,
                blurRadius: 10,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNavIcon(context, 'assets/svgs/home.svg', 0, colorScheme),
              _buildNavIcon(context, 'assets/svgs/services.svg', 1, colorScheme),
              _buildNavIcon(context, 'assets/svgs/services.svg', 2, colorScheme),
              _buildNavIcon(context, 'assets/svgs/more.svg', 3, colorScheme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavIcon(BuildContext context, String iconPath, int index, ColorScheme colorScheme) {
    final bool isSelected = navigationShell.currentIndex == index;

    return GestureDetector(
      onTap: () => _onTap(context, index),
      child: Container(
        width: screenWidth * 0.12,
        height: screenWidth * 0.12,
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primaryContainer : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: SvgPicture.asset(
            iconPath,
            // ignore: deprecated_member_use
            color: isSelected ? colorScheme.primary : colorScheme.outline,
            height: screenWidth * 0.06, // Smaller, more reasonable size
            width: screenWidth * 0.06,
          ),
        ),
      ),
    );
  }

  void _onTap(BuildContext context, int index) {
    navigationShell.goBranch(index, initialLocation: true);
  }
}