import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class MechanicalSetupCard extends StatelessWidget {
  final double? width;

  const MechanicalSetupCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final hw = hwState.hw;

    if (hw == null) return const SizedBox.shrink();

    return ConfigSection(
      title: l10n.hwMechConfig,
      width: width,
      children: [
        ThemedSlider(
          label: l10n.hwPolePairs,
          tooltip: l10n.helpPolePairs,
          value: hw.polePairs.toDouble(),
          min: 1,
          max: 50,
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.polePairs.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSwitch(
          label: l10n.hwEncoderDir,
          tooltip: l10n.helpEncoderDir,
          value: hw.encoderDirection == 1,
          onChanged: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.encoderDirection.value,
              val ? 1 : -1,
            );
          },
        ),
        const SizedBox(height: 8),
        ThemedSwitch(
          label: l10n.hwForceDir,
          tooltip: l10n.helpForceDir,
          value: hw.forceDirection == 1,
          onChanged: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.forceInvert.value,
              val ? 1 : -1,
            );
          },
        ),
        const SizedBox(height: 8),
        ThemedSwitch(
          label: l10n.hwDebugTorque,
          tooltip: l10n.helpDebugTorque,
          value: hw.debugTorque == 1,
          onChanged: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.debugTorque.value,
              val ? 1 : 0,
            );
          },
        ),
      ],
    );
  }
}
