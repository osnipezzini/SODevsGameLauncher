import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class SpiLatchSelector extends StatelessWidget {
  const SpiLatchSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final gpio = hwState.gpio;

    if (gpio == null) return const SizedBox.shrink();

    final latchModes = [
      SelectOption(label: l10n.spiLatchUp, value: 0),
      SelectOption(label: l10n.spiLatchDown, value: 1),
    ];

    return SizedBox(
      width: 380,
      child: ThemedSelect<int>(
        label: l10n.settingsSpiLatch,
        value: gpio.spiLatchMode,
        options: latchModes,
        onChanged: (val) {
          hwState.updateHardwareSetting(
            HardwareSettingId.spiLatchMode.value,
            val,
          );
        },
      ),
    );
  }
}
