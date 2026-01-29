import 'package:flutter/material.dart';

class WheelPainter extends CustomPainter {
  final Color rimColor;
  final Color spokeColor;
  final Color markerColor;

  WheelPainter({
    required this.rimColor,
    required this.spokeColor,
    required this.markerColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Rim
    final rimPaint = Paint()
      ..color = rimColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;
    canvas.drawCircle(center, radius - 6, rimPaint);

    // Spokes
    final spokePaint = Paint()
      ..color = spokeColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 6;

    // Horizontal spoke
    canvas.drawLine(
      Offset(center.dx - radius + 15, center.dy),
      Offset(center.dx + radius - 15, center.dy),
      spokePaint,
    );

    // Bottom vertical spoke
    canvas.drawLine(
      center,
      Offset(center.dx, center.dy + radius - 15),
      spokePaint,
    );

    // Marker at top
    final markerPaint = Paint()
      ..color = markerColor
      ..style = PaintingStyle.fill;

    final markerRect = Rect.fromCenter(
      center: Offset(center.dx, center.dy - radius + 15),
      width: 6,
      height: 15,
    );
    canvas.drawRect(markerRect, markerPaint);
  }

  @override
  bool shouldRepaint(covariant WheelPainter oldDelegate) {
    return oldDelegate.rimColor != rimColor ||
        oldDelegate.spokeColor != spokeColor ||
        oldDelegate.markerColor != markerColor;
  }
}
