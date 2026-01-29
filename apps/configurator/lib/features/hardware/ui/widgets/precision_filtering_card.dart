import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class PrecisionFilteringCard extends StatelessWidget {
  final double? width;

  const PrecisionFilteringCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final hw = hwState.hw;

    if (hw == null) return const SizedBox.shrink();

    return ConfigSection(
      title: l10n.hwAdvanced,
      width: width,
      children: [
        ThemedSlider(
          label: l10n.hwEncoderCpr,
          tooltip: l10n.helpEncoderCpr,
          value: hw.encoderCpr.toDouble(),
          min: 1,
          max: 65535,
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.encoderCPR.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.hwSpeedBuffer,
          tooltip: l10n.helpSpeedBuffer,
          value: hw.speedBufferSize.toDouble(),
          min: 1,
          max: 255,
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.speedBufferSize.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.hwPositionSmoothing,
          tooltip: l10n.helpPositionSmoothing,
          value: hw.positionSmoothing.toDouble(),
          max: 255,
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.positionSmoothing.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
      ],
    );
  }
}
