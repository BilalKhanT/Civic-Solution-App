import 'dart:math' as math;
import 'package:flutter/material.dart';

class AnimatedGradientBubbles extends StatefulWidget {
  const AnimatedGradientBubbles({
    super.key,
    this.bubbleCount = 4,
    this.colors,
    this.duration = const Duration(seconds: 8),
  });

  final int bubbleCount;
  final List<List<Color>>? colors;
  final Duration duration;

  @override
  State<AnimatedGradientBubbles> createState() => _AnimatedGradientBubblesState();
}

class _AnimatedGradientBubblesState extends State<AnimatedGradientBubbles>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme colorScheme = Theme.of(context).colorScheme;
    final List<List<Color>> colors = widget.colors ?? <List<Color>>[
      <Color>[const Color(0xFF7C3AED).withOpacity(0.55), const Color(0xFF7C3AED).withOpacity(0.0)],
      <Color>[const Color(0xFF06B6D4).withOpacity(0.50), const Color(0xFF06B6D4).withOpacity(0.0)],
      <Color>[const Color(0xFFEC4899).withOpacity(0.50), const Color(0xFFEC4899).withOpacity(0.0)],
      <Color>[const Color(0xFF7C3AED).withOpacity(0.35), const Color(0xFF7C3AED).withOpacity(0.0)],
    ];

    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _controller,
        builder: (BuildContext context, Widget? child) {
          final double t = _controller.value; // 0..1
          return LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              final double w = constraints.maxWidth;
              final double h = constraints.maxHeight;

              return Stack(
                children: <Widget>[
                  _buildBubble(
                    width: w,
                    height: h,
                    radius: math.min(w, h) * 0.48,
                    baseX: 0.60,
                    baseY: 0.25,
                    dxAmp: 0.05,
                    dyAmp: 0.06,
                    phase: 0.0,
                    colors: colors[0],
                  ),
                  _buildBubble(
                    width: w,
                    height: h,
                    radius: math.min(w, h) * 0.28,
                    baseX: 0.80,
                    baseY: 0.65,
                    dxAmp: 0.06,
                    dyAmp: 0.05,
                    phase: 0.33,
                    colors: colors[1],
                  ),
                  _buildBubble(
                    width: w,
                    height: h,
                    radius: math.min(w, h) * 0.22,
                    baseX: 0.60,
                    baseY: 0.80,
                    dxAmp: 0.04,
                    dyAmp: 0.07,
                    phase: 0.66,
                    colors: colors[2],
                  ),
                  _buildBubble(
                    width: w,
                    height: h,
                    radius: math.min(w, h) * 0.18,
                    baseX: 0.92,
                    baseY: 0.40,
                    dxAmp: 0.03,
                    dyAmp: 0.04,
                    phase: 0.18,
                    colors: colors[3],
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBubble({
    required double width,
    required double height,
    required double radius,
    required double baseX,
    required double baseY,
    required double dxAmp,
    required double dyAmp,
    required double phase,
    required List<Color> colors,
  }) {
    final double t = _controller.value;
    final double dx = math.sin((t + phase) * 2 * math.pi) * dxAmp;
    final double dy = math.cos((t + phase) * 2 * math.pi) * dyAmp;

    final double left = (baseX + dx) * width - radius;
    final double top = (baseY + dy) * height - radius;

    return Positioned(
      left: left,
      top: top,
      child: Container(
        width: radius * 2,
        height: radius * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            center: const Alignment(0.0, 0.0),
            radius: 0.85,
            colors: colors,
            stops: const [0.0, 1.0],
          ),
        ),
      ),
    );
  }
}


