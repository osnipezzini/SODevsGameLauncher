import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class EffectsDirectXCard extends StatelessWidget {
  const EffectsDirectXCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final fx = hwState.fx;

    if (fx == null) return const SizedBox.shrink();

    return ConfigSection(
      title: l10n.groupDirectX,
      width: 400,
      children: [
        ThemedSlider(
          label: l10n.effectDxConstant,
          tooltip: l10n.helpEffectDxConstant,
          value: fx.directXConstantStrength.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.directXConstant.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.effectDxPeriodic,
          tooltip: l10n.helpEffectDxPeriodic,
          value: fx.directXPeriodicStrength.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.directXPeriodic.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.effectDxSpring,
          tooltip: l10n.helpEffectDxSpring,
          value: fx.directXSpringStrength.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.directXSpring.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSwitch(
          label: l10n.effectInvertForce,
          tooltip: l10n.helpEffectInvertForce,
          value: fx.directXConstantDirection == 1,
          onChanged: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.directXConstantDirection.value,
              val ? 1 : 0,
            );
          },
        ),
      ],
    );
  }
}
