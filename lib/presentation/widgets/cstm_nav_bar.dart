import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import '../../config/global/app_global.dart';

class NavBar extends StatefulWidget {
  const NavBar({required this.navigationShell, Key? key})
    : super(key: key ?? const ValueKey<String>('ScaffoldNavBar'));

  final StatefulNavigationShell navigationShell;

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  late int _previousIndex;

  @override
  void initState() {
    super.initState();
    _previousIndex = widget.navigationShell.currentIndex;
  }

  @override
  void didUpdateWidget(NavBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.navigationShell.currentIndex !=
        widget.navigationShell.currentIndex) {
      setState(() {
        _previousIndex = oldWidget.navigationShell.currentIndex;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isMoreSelected = widget.navigationShell.currentIndex == 4;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (bool didPop, dynamic result) async {
        if (!didPop) {
          _onTap(context, 0);
        }
      },
      child: Scaffold(
        backgroundColor: isMoreSelected
            ? colorScheme.scrim
            : colorScheme.surface,
        body: Stack(
          children: [
            widget.navigationShell,
            Positioned(
              left: 0,
              right: 0,
              bottom: -screenHeight * 0.02,
              child: SafeArea(
                top: false,
                child: Material(
                  color: Colors.transparent,
                  elevation: 0,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeInOutCubic,
                    height: isMoreSelected ? screenHeight : screenHeight * 0.065,
                    margin: isMoreSelected
                        ? EdgeInsets.zero
                        : EdgeInsets.only(
                            left: screenWidth * 0.12,
                            right: screenWidth * 0.12,
                            bottom: screenHeight * 0.025,
                          ),
                    decoration: BoxDecoration(
                      color: isMoreSelected
                          ? colorScheme.surfaceContainer
                          : colorScheme.primary,
                      borderRadius: isMoreSelected
                          ? BorderRadius.zero
                          : BorderRadius.circular(50),
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final double iconWidth = screenWidth * 0.12;
                        final double spacing = screenWidth * 0.03;
                        final double rowWidth = (5 * iconWidth) + (4 * spacing);

                        return Stack(
                          children: [
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: isMoreSelected ? screenHeight * 0.025 : 0,
                              child: Stack(
                                alignment: Alignment.center,
                                children: [
                                  buildAnimatedIndicator(
                                    previousIndex: _previousIndex,
                                    currentIndex: widget.navigationShell.currentIndex,
                                    colorScheme: colorScheme,
                                    isMoreSelected: isMoreSelected,
                                    rowWidth: rowWidth,
                                    screenWidthValue: screenWidth,
                                    containerWidth: constraints.maxWidth,
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      buildNavIcon(
                                        context,
                                        'assets/svgs/home.svg',
                                        0,
                                        colorScheme,
                                        isMoreSelected,
                                      ),
                                      SizedBox(width: screenWidth * 0.03),
                                      buildNavIcon(
                                        context,
                                        'assets/svgs/family.svg',
                                        1,
                                        colorScheme,
                                        isMoreSelected,
                                      ),
                                      SizedBox(width: screenWidth * 0.03),
                                      buildNavIcon(
                                        context,
                                        'assets/svgs/vehicle.svg',
                                        2,
                                        colorScheme,
                                        isMoreSelected,
                                      ),
                                      SizedBox(width: screenWidth * 0.03),
                                      buildNavIcon(
                                        context,
                                        'assets/svgs/sos.svg',
                                        3,
                                        colorScheme,
                                        isMoreSelected,
                                      ),
                                      SizedBox(width: screenWidth * 0.03),
                                      buildNavIcon(
                                        context,
                                        'assets/svgs/more.svg',
                                        4,
                                        colorScheme,
                                        isMoreSelected,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNavIcon(
    BuildContext context,
    String iconPath,
    int index,
    ColorScheme colorScheme,
    bool isMore,
  ) {
    final bool isSelected = widget.navigationShell.currentIndex == index;
    return GestureDetector(
      onTap: () => _onTap(context, index),
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: screenWidth * 0.12,
        height: screenWidth * 0.135,
        alignment: Alignment.center,
        child: SvgPicture.asset(
          iconPath,
          // ignore: deprecated_member_use
          color: isSelected
              ? colorScheme.primary
              : (isMore ? colorScheme.primary : colorScheme.scrim),
          height: screenWidth * 0.06,
          width: screenWidth * 0.06,
        ),
      ),
    );
  }

  Widget buildAnimatedIndicator({
    required int previousIndex,
    required int currentIndex,
    required ColorScheme colorScheme,
    required bool isMoreSelected,
    required double rowWidth,
    required double screenWidthValue,
    required double containerWidth,
  }) {
    final double iconWidth = screenWidth * 0.12;
    final double spacing = screenWidth * 0.03;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(
        begin: previousIndex.toDouble(),
        end: currentIndex.toDouble(),
      ),
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeInOut,
      builder: (context, animatedIndex, child) {
        final double containerCenter = containerWidth / 2;
        final double offsetFromCenter =
            (animatedIndex * (iconWidth + spacing)) - (rowWidth / 2);
        final double leftPosition = containerCenter + offsetFromCenter;

        return Positioned(left: leftPosition, child: child!);
      },
      child: Container(
        width: iconWidth,
        height: iconWidth,
        decoration: BoxDecoration(
          color: isMoreSelected && currentIndex == 4
              ? colorScheme.surfaceTint
              : colorScheme.scrim,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  void _onTap(BuildContext context, int index) {
    setState(() {
      _previousIndex = widget.navigationShell.currentIndex;
    });
    widget.navigationShell.goBranch(index, initialLocation: true);
  }
}
