import 'package:flutter/material.dart';
import '../../../config/global/app_global.dart';

class AppCard extends StatefulWidget {
  final String appLogo;
  const AppCard({super.key, required this.appLogo});

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard>
    with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    );
    animation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeInOut,
    ));
    animationController.repeat(reverse: true);
  }

  @override
  void dispose() {
    animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Container(
          width: screenWidth,
          height: screenHeight * 0.45,
          margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.02),
          decoration: BoxDecoration(
            borderRadius: BorderRadiusGeometry.circular(10.0),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color.lerp(
                  const Color(0xFF667eea),
                  const Color(0xFF764ba2),
                  animation.value,
                )!,
                Color.lerp(
                  const Color(0xFFf093fb),
                  const Color(0xFFf5576c),
                  animation.value,
                )!,
                Color.lerp(
                  const Color(0xFF4facfe),
                  const Color(0xFF00f2fe),
                  animation.value,
                )!,
              ],
              stops: const [0.0, 0.5, 1.0],
            ),
          ),
          // child: Center(
          //   child: Image.asset(
          //     widget.appLogo,
          //     height: screenWidth * 0.5,
          //   ),
          // ),
        );
      },
    );
  }
}
