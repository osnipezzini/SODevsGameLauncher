import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SelectOption<T> {
  final String label;
  final T value;

  const SelectOption({required this.label, required this.value});
}

class ThemedSelect<T> extends StatelessWidget {
  final T value;
  final List<SelectOption<T>> options;
  final ValueChanged<T> onChanged;
  final String? label;

  const ThemedSelect({
    super.key,
    required this.value,
    required this.options,
    required this.onChanged,
    this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final fonts = context.fonts;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null)
          Padding(
            padding: const EdgeInsets.only(bottom: 6.0),
            child: Text(
              label!.toUpperCase(),
              style: fonts.labelSmall?.copyWith(
                color: colors.textDim,
                letterSpacing: 0.5,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: colors.bgSidebar,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: colors.border),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              value: value,
              items: options.map((opt) {
                return DropdownMenuItem<T>(
                  value: opt.value,
                  child: Text(
                    opt.label,
                    style: fonts.bodyMedium?.copyWith(color: colors.textMain),
                  ),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) onChanged(val);
              },
              dropdownColor: colors.bgSidebar,
              icon: Icon(Icons.keyboard_arrow_down, color: colors.textDim),
              isExpanded: true,
            ),
          ),
        ),
      ],
    );
  }
}
