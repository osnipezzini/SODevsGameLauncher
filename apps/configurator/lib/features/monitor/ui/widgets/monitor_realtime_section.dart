import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';

import '../../../../l10n/app_localizations.dart';
import 'analog_monitor.dart';
import 'buttons_grid.dart';

class MonitorRealtimeSection extends StatelessWidget {
  final List<int> adcValues;
  final List<int> pinModes;
  final int buttonsMask;

  const MonitorRealtimeSection({
    super.key,
    required this.adcValues,
    required this.pinModes,
    required this.buttonsMask,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          l10n.realtimeData.toUpperCase(),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: colors.textDim,
            letterSpacing: 1.5,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: AnalogMonitor(adcValues: adcValues, pinModes: pinModes),
            ),
            const SizedBox(width: 16),
            Expanded(child: ButtonsGrid(buttonsMask: buttonsMask)),
          ],
        ),
      ],
    );
  }
}
