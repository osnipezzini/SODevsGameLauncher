import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ThemedInfoRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const ThemedInfoRow({
    super.key,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fonts = context.fonts;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: fonts.bodyMedium?.copyWith(
              color: colors.textDim,
              fontSize: 14,
            ),
          ),
          Text(
            value,
            style: fonts.bodyMedium?.copyWith(
              color: valueColor ?? colors.textMain,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
