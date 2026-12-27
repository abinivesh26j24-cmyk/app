import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';

/// Vector-sharp purple footprint emblem for Traceva.
///
/// Draws a paired trailing (left) and leading (right) footprint angled slightly
/// forward to communicate motion and traceability.
class TracevaFootprintLogo extends StatelessWidget {
  const TracevaFootprintLogo({
    super.key,
    this.size = 76,
    this.leftStepProgress = 1.0,
    this.rightStepProgress = 1.0,
    this.isDark = false,
  });

  /// Square dimension of the logo canvas.
  final double size;

  /// Opacity/scale progress (0..1) for the trailing left footprint.
  final double leftStepProgress;

  /// Opacity/scale progress (0..1) for the leading right footprint.
  final double rightStepProgress;

  /// Adapts gradient brightness for dark surfaces.
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _FootprintLogoPainter(
          leftProgress: leftStepProgress.clamp(0.0, 1.0),
          rightProgress: rightStepProgress.clamp(0.0, 1.0),
          isDark: isDark,
        ),
      ),
    );
  }
}

class _FootprintLogoPainter extends CustomPainter {
  const _FootprintLogoPainter({
    required this.leftProgress,
    required this.rightProgress,
    required this.isDark,
  });

  final double leftProgress;
  final double rightProgress;
  final bool isDark;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / 100.0;
    canvas.save();
    canvas.scale(scale, scale);

    // Trailing left footprint (lower-left, slightly softer purple)
    if (leftProgress > 0) {
      final gradient = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: isDark
            ? [
                TracevaColors.softLavender.withOpacity(0.90 * leftProgress),
                TracevaColors.accentViolet.withOpacity(0.85 * leftProgress),
              ]
            : [
                TracevaColors.accentViolet.withOpacity(0.90 * leftProgress),
                TracevaColors.primaryPurple.withOpacity(0.82 * leftProgress),
              ],
      );
      _drawFootprint(
        canvas,
        center: const Offset(34, 62),
        rotationRad: -0.24,
        scale: 0.72 * (0.82 + 0.18 * leftProgress),
        gradient: gradient,
        mirrorX: false,
      );
    }

    // Leading right footprint (upper-right, bold hero purple)
    if (rightProgress > 0) {
      final gradient = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: isDark
            ? [
                const Color(0xFFDDD6FE).withOpacity(rightProgress),
                TracevaColors.accentViolet.withOpacity(rightProgress),
                TracevaColors.vividPurple.withOpacity(rightProgress),
              ]
            : [
                TracevaColors.vividPurple.withOpacity(rightProgress),
                TracevaColors.primaryPurple.withOpacity(rightProgress),
                TracevaColors.deepPurple.withOpacity(rightProgress),
              ],
      );
      _drawFootprint(
        canvas,
        center: const Offset(64, 41),
        rotationRad: 0.18,
        scale: 0.84 * (0.82 + 0.18 * rightProgress),
        gradient: gradient,
        mirrorX: true,
      );
    }

    canvas.restore();
  }

  void _drawFootprint(
    Canvas canvas, {
    required Offset center,
    required double rotationRad,
    required double scale,
    required Gradient gradient,
    required bool mirrorX,
  }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotationRad);
    canvas.scale(mirrorX ? -scale : scale, scale);

    final rect = const Rect.fromLTWH(-20, -34, 40, 68);
    final paint = Paint()
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    // Main sculpted sole (forefoot + natural inner arch + rounded heel)
    final sole = Path()
      ..moveTo(-2, -13)
      ..cubicTo(9, -14, 15, -6, 13, 4)
      ..cubicTo(11, 10, 6, 14, 7, 21)
      ..cubicTo(8, 28, 3, 33, -3, 32)
      ..cubicTo(-9, 31, -12, 25, -10, 18)
      ..cubicTo(-8, 12, -11, 7, -13, 0)
      ..cubicTo(-15, -8, -10, -13, -2, -13)
      ..close();

    canvas.drawPath(sole, paint);

    // 5 graduated toes arranged in a natural forward arc
    const toes = [
      (Offset(9.5, -21.5), 4.6, 6.2, 0.16), // big toe (inner)
      (Offset(1.8, -23.5), 3.3, 4.7, 0.06),
      (Offset(-4.6, -21.4), 2.9, 4.1, -0.06),
      (Offset(-9.8, -17.5), 2.5, 3.6, -0.18),
      (Offset(-13.8, -12.6), 2.1, 3.0, -0.28), // pinky toe (outer)
    ];

    for (final (pos, rx, ry, angle) in toes) {
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(angle);
      canvas.drawOval(
        Rect.fromCenter(center: Offset.zero, width: rx * 2, height: ry * 2),
        paint,
      );
      canvas.restore();
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _FootprintLogoPainter oldDelegate) {
    return oldDelegate.leftProgress != leftProgress ||
        oldDelegate.rightProgress != rightProgress ||
        oldDelegate.isDark != isDark;
  }
}

/// Glassmorphic rounded-square badge framing the Traceva purple footprint logo.
class TracevaLogoBadge extends StatelessWidget {
  const TracevaLogoBadge({
    super.key,
    this.size = 116,
    this.leftStepProgress = 1.0,
    this.rightStepProgress = 1.0,
  });

  final double size;
  final double leftStepProgress;
  final double rightStepProgress;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final radius = BorderRadius.circular(size * 0.28);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [
                  Colors.white.withOpacity(0.14),
                  TracevaColors.accentViolet.withOpacity(0.16),
                ]
              : [
                  Colors.white.withOpacity(0.96),
                  TracevaColors.mistLavender.withOpacity(0.88),
                ],
        ),
        border: Border.all(
          color: isDark
              ? TracevaColors.softLavender.withOpacity(0.28)
              : TracevaColors.accentViolet.withOpacity(0.22),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: (isDark
                    ? TracevaColors.accentViolet
                    : TracevaColors.primaryPurple)
                .withOpacity(isDark ? 0.36 : 0.22),
            blurRadius: 36,
            offset: const Offset(0, 16),
            spreadRadius: -4,
          ),
          if (!isDark)
            BoxShadow(
              color: Colors.white.withOpacity(0.9),
              blurRadius: 12,
              offset: const Offset(-4, -4),
            ),
        ],
      ),
      child: Center(
        child: Transform.rotate(
          angle: -0.05 * math.pi / 4,
          child: TracevaFootprintLogo(
            size: size * 0.68,
            leftStepProgress: leftStepProgress,
            rightStepProgress: rightStepProgress,
            isDark: isDark,
          ),
        ),
      ),
    );
  }
}
