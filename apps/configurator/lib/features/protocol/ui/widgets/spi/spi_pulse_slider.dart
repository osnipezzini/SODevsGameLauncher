import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class SpiPulseSlider extends StatelessWidget {
  const SpiPulseSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final gpio = hwState.gpio;

    if (gpio == null) return const SizedBox.shrink();

    return SizedBox(
      width: 380,
      child: ThemedSlider(
        label: l10n.settingsSpiPulse,
        value: gpio.spiClkPulseLength.toDouble(),
        suffix: "µs",
        onChangeEnd: (val) {
          hwState.updateHardwareSetting(
            HardwareSettingId.spiClkPulseLength.value,
            val.toInt(),
          );
        },
        onChanged: (val) {},
      ),
    );
  }
}
