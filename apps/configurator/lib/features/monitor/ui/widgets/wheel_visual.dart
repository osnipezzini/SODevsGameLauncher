import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/shared/theme/app_text_styles.dart';
import 'wheel_painter.dart';

class WheelVisual extends StatelessWidget {
  final int position;
  final int motionRange;

  const WheelVisual({
    super.key,
    required this.position,
    this.motionRange = 900,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // Formula from App.vue: angle = (position / 10000.0) * (range / 2.0)
    final double rotationDegrees = (position / 10000.0) * (motionRange / 2.0);
    final double rotationRadians = rotationDegrees * (math.pi / 180.0);

    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Transform.rotate(
            angle: rotationRadians,
            child: SizedBox(
              width: 140,
              height: 140,
              child: CustomPaint(
                painter: WheelPainter(
                  rimColor: const Color(0xFF222222),
                  spokeColor: const Color(0xFF333333),
                  markerColor: colors.accent,
                ),
              ),
            ),
          ),
          Text(
            '${rotationDegrees.toStringAsFixed(1)}°',
            style: AppTextStyles.monoDisplay.copyWith(
              fontSize: 20,
              color: colors.textMain,
              shadows: [const Shadow(color: Colors.black54, blurRadius: 10)],
            ),
          ),
        ],
      ),
    );
  }
}
