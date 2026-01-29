import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ConfigSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final double? width;
  final EdgeInsetsGeometry padding;

  const ConfigSection({
    super.key,
    required this.title,
    required this.children,
    this.width,
    this.padding = const EdgeInsets.all(24),
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fonts = context.fonts;

    return Container(
      width: width,
      padding: padding,
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title.toUpperCase(),
            style: fonts.labelSmall?.copyWith(
              color: colors.accent,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
            ),
          ),
          const SizedBox(height: 24),
          ...children,
        ],
      ),
    );
  }
}
