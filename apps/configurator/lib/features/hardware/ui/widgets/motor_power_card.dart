import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class MotorPowerCard extends StatelessWidget {
  final double? width;

  const MotorPowerCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final hw = hwState.hw;

    if (hw == null) return const SizedBox.shrink();

    return ConfigSection(
      title: l10n.groupMotor,
      width: width,
      children: [
        ThemedSwitch(
          label: l10n.labelsFfbActive,
          tooltip: l10n.helpDebugTorque, // Placeholder as in original code
          value: hw.forceEnabled == 1,
          onChanged: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.forceEnabled.value,
              val ? 1 : 0,
            );
          },
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.hwPowerLimit,
          tooltip: l10n.helpPowerLimit,
          value: hw.powerLimit.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.powerLimit.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.hwBrakingLimit,
          tooltip: l10n.helpBrakingLimit,
          value: hw.brakingLimit.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.brakingLimit.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.hwAmplifierGain,
          tooltip: l10n.helpAmplifierGain,
          value: hw.amplifierGain.toDouble(),
          suffix: "%",
          max: 500,
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.amplifierGain.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
      ],
    );
  }
}
