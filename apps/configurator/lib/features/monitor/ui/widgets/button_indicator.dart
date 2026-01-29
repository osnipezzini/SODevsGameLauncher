import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';

class ButtonIndicator extends StatelessWidget {
  final int index;
  final bool isPressed;
  final double size;

  const ButtonIndicator({
    super.key,
    required this.index,
    required this.isPressed,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isPressed ? colors.accent : colors.bgMain,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(
          color: isPressed ? colors.accent : colors.border,
          width: 1,
        ),
        boxShadow: isPressed
            ? [
                BoxShadow(
                  color: colors.accent.withValues(alpha: 0.4),
                  blurRadius: 4,
                ),
              ]
            : null,
      ),
      child: Text(
        '$index',
        style: TextStyle(
          fontSize: 10,
          color: isPressed ? Colors.white : colors.textDim,
          fontWeight: isPressed ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
