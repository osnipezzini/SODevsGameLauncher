import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'axis_bar.dart';

class AnalogMonitor extends StatelessWidget {
  final List<int> adcValues;
  final List<int> pinModes;

  const AnalogMonitor({
    super.key,
    required this.adcValues,
    this.pinModes = const [],
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    if (adcValues.isEmpty) {
      return const SizedBox.shrink();
    }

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
              Icon(Icons.tune, size: 16, color: colors.textDim),
              const SizedBox(width: 8),
              Text(
                l10n.monitorAnalog,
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
              return Wrap(
                spacing: 16,
                runSpacing: 16,
                children: List.generate(adcValues.length, (index) {
                  // Only show if pinMode is 2 (Analog) or list is empty (fallback)
                  if (pinModes.isNotEmpty &&
                      index < pinModes.length &&
                      pinModes[index] != 2) {
                    return const SizedBox.shrink();
                  }

                  final width = (constraints.maxWidth - 16) / 2;
                  return SizedBox(
                    width: width,
                    child: AxisBar(index: index, value: adcValues[index]),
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
