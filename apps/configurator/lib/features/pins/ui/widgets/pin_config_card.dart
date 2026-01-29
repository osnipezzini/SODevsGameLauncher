import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';

class PinConfigCard extends StatelessWidget {
  final int index;
  final int currentMode;
  final List<SelectOption<int>> options;
  final ValueChanged<int> onChanged;

  const PinConfigCard({
    super.key,
    required this.index,
    required this.currentMode,
    required this.options,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.border.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          ThemedBadge(
            label: "${l10n.pinLabel} $index",
            color: colors.accent.withValues(alpha: 0.1),
            textColor: colors.accent,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: ThemedSelect<int>(
              value: currentMode,
              options: options,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}
