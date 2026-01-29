import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Wrap(
          spacing: 24,
          runSpacing: 24,
          children: [
            // FFB Diagnostics
            ConfigSection(
              title: l10n.toolsFfbDiagnostics,
              width: 400,
              children: [
                Text(
                  l10n.toolsFfbDesc,
                  style: fonts.labelSmall?.copyWith(color: colors.textDim),
                ),
                const SizedBox(height: 16),
                ThemedSlider(
                  label: l10n.toolsConstantForce,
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
            ),

            // Maintenance
            ConfigSection(
              title: l10n.toolsMaintenance,
              width: 400,
              children: [
                Text(
                  l10n.toolsMaintenanceDesc,
                  style: fonts.labelSmall?.copyWith(color: colors.textDim),
                ),
                const SizedBox(height: 16),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(l10n.toolsRecalibrate),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orange,
                    side: const BorderSide(color: Colors.orange),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(l10n.toolsEnterDfu),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () {},
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: const BorderSide(color: Colors.red),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(l10n.toolsFactoryReset),
                ),
              ],
            ),

            // Mapping Service
            ConfigSection(
              title: l10n.toolsMappingService,
              width: 400,
              children: [
                Text(
                  l10n.toolsMappingDesc,
                  style: fonts.labelSmall?.copyWith(color: colors.textDim),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      "${l10n.statusLabel}: ",
                      style: fonts.labelSmall?.copyWith(color: colors.textDim),
                    ),
                    ThemedBadge(
                      label: l10n.statusServiceActive,
                      color: Colors.green.withValues(alpha: 0.1),
                      textColor: Colors.green,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.accent.withValues(alpha: 0.2),
                    foregroundColor: colors.accent,
                    side: BorderSide(color: colors.accent),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(l10n.stopService),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
