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
      height: 220,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: colors.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Expanded(
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Background subtle circle
                Container(
                  width: 155,
                  height: 155,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colors.border.withValues(alpha: 0.2),
                      width: 1,
                    ),
                  ),
                ),

                // The Wheel
                Transform.rotate(
                  angle: rotationRadians,
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: const BoxDecoration(shape: BoxShape.circle),
                    child: CustomPaint(
                      painter: WheelPainter(
                        rimColor: const Color(0xFF1A1A1A),
                        spokeColor: const Color(0xFF2C2C2C),
                        markerColor: colors.accent,
                        accentGlow: colors.accentGlow,
                      ),
                    ),
                  ),
                ),

                // Center readout (Floating)
                Positioned(
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: colors.border.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Text(
                      '${rotationDegrees.toStringAsFixed(1)}°',
                      style: AppTextStyles.monoDisplay.copyWith(
                        fontSize: 18,
                        color: colors.textMain,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
