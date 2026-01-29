import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';

class MonitorToolButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final String tooltip;
  final bool active;

  const MonitorToolButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(4),
        child: Container(
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: active
                ? colors.accent.withValues(alpha: 0.2)
                : Colors.white10,
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(
            icon,
            size: 16,
            color: active ? colors.accent : Colors.white70,
          ),
        ),
      ),
    );
  }
}
