import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';

class ChartToolBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const ChartToolBtn({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          border: Border.all(color: colors.border),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: colors.textDim),
            const SizedBox(width: 6),
            Text(label, style: TextStyle(fontSize: 12, color: colors.textMain)),
          ],
        ),
      ),
    );
  }
}
