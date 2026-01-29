import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/shared/theme/app_text_styles.dart';

class AxisBar extends StatelessWidget {
  final int index;
  final int value;

  const AxisBar({super.key, required this.index, required this.value});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    // Normalized value 0.0 - 1.0 (Assuming 12-bit ADC 0-4095 for now)
    final double percent = (value / 4095).clamp(0.0, 1.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Axis ${index + 1}',
              style: TextStyle(color: colors.textMain, fontSize: 12),
            ),
            Text(
              '$value',
              style: AppTextStyles.monoSmall.copyWith(color: colors.textDim),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 8,
          decoration: BoxDecoration(
            color: colors.bgMain,
            borderRadius: BorderRadius.circular(4),
          ),
          child: FractionallySizedBox(
            widthFactor: percent,
            child: Container(
              decoration: BoxDecoration(
                color: colors.accent,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
