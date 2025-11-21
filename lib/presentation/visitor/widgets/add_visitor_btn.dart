import 'dart:math' as math;
import 'package:flutter/material.dart';

class AddVisitorButton extends StatefulWidget {
  final double size;
  final Duration duration;
  final ColorScheme colorScheme;
  final Function() onPress;

  const AddVisitorButton({
    super.key,
    this.size = 56,
    this.duration = const Duration(seconds: 3),
    required this.colorScheme,
    required this.onPress,
  });

  @override
  State<AddVisitorButton> createState() => _AddVisitorButtonState();
}

class _AddVisitorButtonState extends State<AddVisitorButton>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  late Animation<double> animation;

  @override
  void initState() {
    super.initState();
    controller = AnimationController(vsync: this, duration: widget.duration);
    animation = CurvedAnimation(parent: controller, curve: Curves.easeInOut);
    controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final baseColors = <Color>[
      const Color(0xFF667eea),
      const Color(0xFF764ba2),
      const Color(0xFFf093fb),
      const Color(0xFFf5576c),
      const Color(0xFF4facfe),
      const Color(0xFF00f2fe),
    ];

    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        final c01 = Color.lerp(baseColors[0], baseColors[1], animation.value)!;
        final c23 = Color.lerp(baseColors[2], baseColors[3], animation.value)!;
        final c45 = Color.lerp(baseColors[4], baseColors[5], animation.value)!;

        final highlightCenter = Alignment(
          -0.35 + 0.12 * math.sin(2 * math.pi * animation.value),
          -0.35 + 0.12 * math.cos(2 * math.pi * animation.value),
        );
        final centerColor = Color.lerp(c01, c23, 0.35)!;

        return InkWell(
          onTap: widget.onPress,
          child: SizedBox(
            height: widget.size,
            width: widget.size,
            child: ClipOval(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          center: highlightCenter,
                          radius: 0.9,
                          colors: [centerColor, c23, c45],
                          stops: const [0.0, 0.55, 1.0],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: c23.withValues(alpha: 0.45),
                            blurRadius: 18,
                            spreadRadius: 1,
                            offset: const Offset(0, 8),
                          ),
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.25),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Center(
                    child: Icon(
                      Icons.add,
                      color: widget.colorScheme.primaryContainer,
                      size: widget.size * 0.4,
                    ),
                  ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12),
                          width: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
