import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:logging/logging.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/settings_state.dart';

class AdvancedSettingsCard extends StatelessWidget {
  final double? width;
  const AdvancedSettingsCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final settings = context.watch<SettingsState>();

    int currentLevelValue = 3;
    if (settings.minLogLevel == Level.SEVERE) currentLevelValue = 1;
    if (settings.minLogLevel == Level.WARNING) currentLevelValue = 2;
    if (settings.minLogLevel == Level.INFO) currentLevelValue = 3;
    if (settings.minLogLevel == Level.FINE) currentLevelValue = 4;

    return ConfigSection(
      title: l10n.settingsAdvanced,
      width: width,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.settingsMinLogLevel,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    l10n.settingsMinLogLevelDesc,
                    style: TextStyle(color: colors.textDim, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 16),
            SizedBox(
              width: 120,
              child: ThemedSelect<int>(
                value: currentLevelValue,
                options: const [
                  SelectOption(label: 'Error', value: 1),
                  SelectOption(label: 'Warn', value: 2),
                  SelectOption(label: 'Info', value: 3),
                  SelectOption(label: 'Debug', value: 4),
                ],
                onChanged: (val) {
                  Level newLevel = Level.INFO;
                  if (val == 1) newLevel = Level.SEVERE;
                  if (val == 2) newLevel = Level.WARNING;
                  if (val == 3) newLevel = Level.INFO;
                  if (val == 4) newLevel = Level.FINE;

                  settings.setMinLogLevel(newLevel);
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        ThemedSwitch(
          label: l10n.settingsDebugMode,
          tooltip: l10n.settingsDebugDesc,
          value: settings.debugMode,
          onChanged: (val) {
            settings.setDebugMode(val);
          },
        ),
      ],
    );
  }
}
