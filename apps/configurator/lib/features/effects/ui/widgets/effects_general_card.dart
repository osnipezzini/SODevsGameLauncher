import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class EffectsGeneralCard extends StatelessWidget {
  const EffectsGeneralCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final fx = hwState.fx;

    if (fx == null) return const SizedBox.shrink();

    return ConfigSection(
      title: l10n.groupGeneral,
      width: 400,
      children: [
        ThemedSlider(
          label: l10n.effectMotionRange,
          tooltip: l10n.helpEffectMotionRange,
          value: fx.motionRange.toDouble(),
          min: 180,
          max: 1440,
          suffix: "°",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.motionRange.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.effectTotalStrength,
          tooltip: l10n.helpEffectTotalStrength,
          value: fx.totalEffectStrength.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.totalEffectStrength.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
      ],
    );
  }
}
