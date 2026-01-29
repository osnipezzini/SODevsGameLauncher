import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ThemedBadge extends StatelessWidget {
  final String label;
  final Color? color;
  final Color? textColor;

  const ThemedBadge({
    super.key,
    required this.label,
    this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fonts = context.fonts;
    final effectiveColor = color ?? colors.accent.withValues(alpha: 0.15);
    final effectiveTextColor = textColor ?? colors.accent;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: effectiveColor,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: effectiveTextColor.withValues(alpha: 0.3)),
      ),
      child: Text(
        label.toUpperCase(),
        style: fonts.labelSmall?.copyWith(
          color: effectiveTextColor,
          fontSize: 10,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
