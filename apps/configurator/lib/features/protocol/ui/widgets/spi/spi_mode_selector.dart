import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class SpiModeSelector extends StatelessWidget {
  const SpiModeSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final gpio = hwState.gpio;

    if (gpio == null) return const SizedBox.shrink();

    final spiModes = [
      SelectOption(label: l10n.spiMode0, value: 0),
      SelectOption(label: l10n.spiMode1, value: 1),
      SelectOption(label: l10n.spiMode2, value: 2),
      SelectOption(label: l10n.spiMode3, value: 3),
    ];

    return SizedBox(
      width: 380,
      child: ThemedSelect<int>(
        label: l10n.settingsSpiMode,
        value: gpio.spiMode,
        options: spiModes,
        onChanged: (val) {
          hwState.updateHardwareSetting(HardwareSettingId.spiMode.value, val);
        },
      ),
    );
  }
}
