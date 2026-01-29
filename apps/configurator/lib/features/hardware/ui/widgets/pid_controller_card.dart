import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class PidControllerCard extends StatelessWidget {
  final double? width;

  const PidControllerCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final colors = context.colors;
    final fonts = context.fonts;
    final hw = hwState.hw;

    if (hw == null) return const SizedBox.shrink();

    return ConfigSection(
      title: l10n.groupPID,
      width: width,
      children: [
        Text(
          l10n.groupPIDDesc,
          style: fonts.labelSmall?.copyWith(color: colors.textDim),
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.hwPGain,
          tooltip: l10n.helpPGain,
          value: hw.proportionalGain.toDouble(),
          max: 2000,
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.pGain.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.hwIGain,
          tooltip: l10n.helpIGain,
          value: hw.integralGain.toDouble(),
          max: 1000,
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.iGain.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
      ],
    );
  }
}
