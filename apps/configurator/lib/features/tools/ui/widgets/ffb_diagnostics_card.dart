import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';

class FfbDiagnosticsCard extends StatelessWidget {
  final double? width;
  const FfbDiagnosticsCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;

    return ConfigSection(
      title: l10n.toolsFfbDiagnostics,
      width: width,
      children: [
        Text(
          l10n.toolsFfbDesc,
          style: fonts.labelSmall?.copyWith(color: colors.textDim),
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.toolsConstantForce,
          tooltip: l10n.helpToolsFfb,
          value: 0,
          min: -100,
          max: 100,
          suffix: "%",
          onChanged: (val) {
            // Send FFB Test
          },
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.toolsSineWave,
          tooltip: l10n.helpToolsFfb,
          value: 0,
          min: 0,
          max: 100,
          suffix: "%",
          onChanged: (val) {
            // Send FFB Test
          },
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orange.withValues(alpha: 0.2),
            foregroundColor: Colors.orange,
            side: const BorderSide(color: Colors.orange),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(l10n.toolsStopAll),
        ),
      ],
    );
  }
}
