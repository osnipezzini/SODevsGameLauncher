import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class CalibrationCard extends StatelessWidget {
  final double? width;

  const CalibrationCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final hw = hwState.hw;

    if (hw == null) return const SizedBox.shrink();

    return ConfigSection(
      title: l10n.hwCalibration,
      width: width,
      children: [
        ThemedSlider(
          label: l10n.hwCalibrationSpeed,
          tooltip: l10n.helpCalibrationSpeed,
          value: hw.calibrationSpeed.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.calibrationSpeed.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.hwCalibrationMagnitude,
          tooltip: l10n.helpCalibrationMagnitude,
          value: hw.calibrationMagnitude.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.calibrationMagnitude.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
      ],
    );
  }
}
