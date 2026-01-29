import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ThemedSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final String? label;
  final String? tooltip;

  const ThemedSwitch({
    super.key,
    required this.value,
    required this.onChanged,
    this.label,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fonts = context.fonts;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (label != null)
              Text(
                label!.toUpperCase(),
                style: fonts.labelSmall?.copyWith(
                  color: colors.textDim,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
            if (tooltip != null) ...[
              const SizedBox(width: 4),
              Tooltip(
                message: tooltip!,
                child: Icon(
                  Icons.help_outline,
                  size: 14,
                  color: colors.textDim,
                ),
              ),
            ],
          ],
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: colors.accent,
          activeTrackColor: colors.accent.withValues(alpha: 0.3),
        ),
      ],
    );
  }
}
