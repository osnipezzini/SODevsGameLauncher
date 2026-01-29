import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'button_indicator.dart';

class ButtonsGrid extends StatelessWidget {
  final int buttonsMask;
  final int count;

  const ButtonsGrid({super.key, required this.buttonsMask, this.count = 32});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.grid_view, size: 16, color: colors.textDim),
              const SizedBox(width: 8),
              Text(
                l10n.monitorButtons,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.textDim,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              const double btnSize = 32;
              const double spacing = 8;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: List.generate(count, (index) {
                  final isPressed = ((buttonsMask >> index) & 1) == 1;
                  return ButtonIndicator(
                    index: index + 1,
                    isPressed: isPressed,
                    size: btnSize,
                  );
                }),
              );
            },
          ),
        ],
      ),
    );
  }
}
