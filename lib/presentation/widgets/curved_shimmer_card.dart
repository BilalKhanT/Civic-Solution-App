import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../../config/global/app_global.dart';

class CurvedGradientCard extends StatefulWidget {
  final double height;
  final BorderRadiusGeometry? borderRadius;
  final List<Color>? colors;
  final List<double>? stops;
  final Duration duration;
  final Widget? child;

  const CurvedGradientCard({
    super.key,
    required this.height,
    this.borderRadius,
    this.colors,
    this.stops,
    this.duration = const Duration(seconds: 4),
    this.child,
  });

  @override
  State<CurvedGradientCard> createState() => _CurvedGradientCardState();
}

class _CurvedGradientCardState extends State<CurvedGradientCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final defaultColors = <Color>[
      const Color(0xFF667eea),
      const Color(0xFF764ba2),
      const Color(0xFFf093fb),
      const Color(0xFFf5576c),
      const Color(0xFF4facfe),
      const Color(0xFF00f2fe),
    ];

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        final colors = widget.colors ?? defaultColors;
        final blended = <Color>[
          Color.lerp(colors[0], colors[1], _animation.value)!,
          Color.lerp(colors[2], colors[3], _animation.value)!,
          Color.lerp(colors[4], colors[5], _animation.value)!,
        ];

        final borderRadius = widget.borderRadius ?? BorderRadius.circular(12.0);

        return Container(
          width: screenWidth,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: blended,
              stops: widget.stops ?? const [0.0, 0.5, 1.0],
            ),
          ),
          child: ClipRRect(
            borderRadius: borderRadius,
            child: Stack(
              children: [
                Positioned.fill(
                  child: CustomPaint(
                    painter: _BlobPainter(t: _animation.value),
                  ),
                ),

              ],
            ),
          ),
        );
      },
    );
  }
}

class _BlobPainter extends CustomPainter {
  final double t;
  _BlobPainter({required this.t});

  @override
  void paint(Canvas canvas, Size size) {
    final List<_BlobSpec> blobs = [
      _BlobSpec(
        baseCenter: Offset(size.width * 0.25, size.height * 0.35),
        dx: 0.15,
        dy: -0.10,
        radius: size.width * 0.55,
        colors: [
          const Color(0xFF7C3AED).withOpacity(0.55),
          const Color(0xFF7C3AED).withOpacity(0.0),
        ],
        speed: 1.0,
      ),
      _BlobSpec(
        baseCenter: Offset(size.width * 0.75, size.height * 0.75),
        dx: -0.12,
        dy: 0.08,
        radius: size.width * 0.60,
        colors: [
          const Color(0xFF06B6D4).withOpacity(0.55),
          const Color(0xFF06B6D4).withOpacity(0.0),
        ],
        speed: 0.8,
      ),
      _BlobSpec(
        baseCenter: Offset(size.width * 0.70, size.height * 0.30),
        dx: 0.10,
        dy: -0.06,
        radius: size.width * 0.45,
        colors: [
          const Color(0xFFEC4899).withOpacity(0.50),
          const Color(0xFFEC4899).withOpacity(0.0),
        ],
        speed: 1.3,
      ),
    ];

    for (final blob in blobs) {
      final center = Offset(
        blob.baseCenter.dx + size.width * blob.dx * math.sin(2 * math.pi * t * blob.speed),
        blob.baseCenter.dy + size.height * blob.dy * math.cos(2 * math.pi * t * blob.speed),
      );

      final paint = Paint()
        ..blendMode = BlendMode.plus
        ..shader = ui.Gradient.radial(
          center,
          blob.radius,
          blob.colors,
          const [0.0, 1.0],
        );

      canvas.drawCircle(center, blob.radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BlobPainter oldDelegate) {
    return oldDelegate.t != t;
  }
}

class _BlobSpec {
  final Offset baseCenter;
  final double dx;
  final double dy;
  final double radius;
  final List<Color> colors;
  final double speed;
  _BlobSpec({
    required this.baseCenter,
    required this.dx,
    required this.dy,
    required this.radius,
    required this.colors,
    required this.speed,
  });
}


