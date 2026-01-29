import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class AxisMonitor extends StatelessWidget {
  final double value;
  final double min;
  final double max;
  final bool showValue;
  final String? suffix;

  const AxisMonitor({
    super.key,
    required this.value,
    this.min = 0,
    this.max = 65535,
    this.showValue = true,
    this.suffix,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fonts = context.fonts;
    final percentage = ((value - min) / (max - min)).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(4),
            border: Border.all(color: colors.border.withValues(alpha: 0.5)),
          ),
          child: Stack(
            children: [
              FractionallySizedBox(
                widthFactor: percentage,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        colors.accent,
                        colors.accent.withValues(alpha: 0.6),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(3),
                    boxShadow: [
                      if (percentage > 0)
                        BoxShadow(
                          color: colors.accent.withValues(alpha: 0.4),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showValue) ...[
          const SizedBox(height: 4),
          Text(
            "${value.toInt()}${suffix ?? ''}",
            textAlign: TextAlign.right,
            style: fonts.labelSmall?.copyWith(
              color: colors.textDim,
              fontSize: 10,
              fontFamily: 'monospace',
            ),
          ),
        ],
      ],
    );
  }
}
