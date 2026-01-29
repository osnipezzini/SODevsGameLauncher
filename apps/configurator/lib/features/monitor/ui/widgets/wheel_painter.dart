import 'package:flutter/material.dart';
import 'dart:math' as math;

class WheelPainter extends CustomPainter {
  final Color rimColor;
  final Color spokeColor;
  final Color markerColor;
  final Color accentGlow;

  WheelPainter({
    required this.rimColor,
    required this.spokeColor,
    required this.markerColor,
    required this.accentGlow,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final rimWidth = size.width * 0.08;

    // Draw Outer Rim Shadow/Glow
    final shadowPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.5)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    canvas.drawCircle(center, radius - 2, shadowPaint);

    // Rim
    final rimPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          rimColor.withValues(alpha: 0.8),
          rimColor,
          rimColor.withValues(alpha: 0.9),
        ],
        stops: const [0.85, 0.95, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = rimWidth;

    canvas.drawCircle(center, radius - (rimWidth / 2), rimPaint);

    // Subtle Inner Shine on Rim
    final shinePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.05)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas.drawCircle(center, radius - rimWidth + 1, shinePaint);

    // Spokes (Modern 3-spoke design)
    final spokePaint = Paint()
      ..color = spokeColor
      ..style = PaintingStyle.fill;

    // Hub (Center piece)
    const hubRadius = 24.0;
    canvas.drawCircle(center, hubRadius, spokePaint);

    // Hub Inner Detail
    final hubDetailPaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(center, hubRadius - 4, hubDetailPaint);

    // Three spokes with slight taper
    void drawSpoke(double angle) {
      final double innerDist = hubRadius - 2;
      final double outerDist = radius - rimWidth + 1;

      final Path path = Path();

      // Calculate points for a tapered spoke
      final p1 = Offset(
        center.dx + innerDist * math.cos(angle - 0.2),
        center.dy + innerDist * math.sin(angle - 0.2),
      );
      final p2 = Offset(
        center.dx + outerDist * math.cos(angle - 0.1),
        center.dy + outerDist * math.sin(angle - 0.1),
      );
      final p3 = Offset(
        center.dx + outerDist * math.cos(angle + 0.1),
        center.dy + outerDist * math.sin(angle + 0.1),
      );
      final p4 = Offset(
        center.dx + innerDist * math.cos(angle + 0.2),
        center.dy + innerDist * math.sin(angle + 0.2),
      );

      path.moveTo(p1.dx, p1.dy);
      path.lineTo(p2.dx, p2.dy);
      path.lineTo(p3.dx, p3.dy);
      path.lineTo(p4.dx, p4.dy);
      path.close();

      canvas.drawPath(path, spokePaint);
    }

    // Horizontal spokes (left/right) and one bottom
    drawSpoke(0); // Right
    drawSpoke(math.pi); // Left
    drawSpoke(math.pi / 2); // Bottom

    // Marker at top (Center reference)
    final markerPaint = Paint()
      ..color = markerColor
      ..maskFilter = const MaskFilter.blur(BlurStyle.solid, 2);

    final Path markerPath = Path();
    final markerTopY = center.dy - radius + 2;
    final markerBottomY = center.dy - radius + rimWidth - 2;

    markerPath.moveTo(center.dx - 4, markerTopY);
    markerPath.lineTo(center.dx + 4, markerTopY);
    markerPath.lineTo(center.dx + 2, markerBottomY);
    markerPath.lineTo(center.dx - 2, markerBottomY);
    markerPath.close();

    // Glow behind marker
    final markerGlowPaint = Paint()
      ..color = accentGlow
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawPath(markerPath, markerGlowPaint);

    canvas.drawPath(markerPath, markerPaint);
  }

  @override
  bool shouldRepaint(covariant WheelPainter oldDelegate) {
    return oldDelegate.rimColor != rimColor ||
        oldDelegate.spokeColor != spokeColor ||
        oldDelegate.markerColor != markerColor;
  }
}
