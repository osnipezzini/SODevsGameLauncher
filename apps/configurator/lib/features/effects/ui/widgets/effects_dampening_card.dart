import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class EffectsDampeningCard extends StatelessWidget {
  const EffectsDampeningCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final fx = hwState.fx;

    if (fx == null) return const SizedBox.shrink();

    return ConfigSection(
      title: l10n.groupDampening,
      width: 400,
      children: [
        ThemedSlider(
          label: l10n.effectIntegratedSpring,
          tooltip: l10n.helpEffectIntegratedSpring,
          value: fx.integratedSpringStrength.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.integratedSpring.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.effectStaticDampening,
          tooltip: l10n.helpEffectStaticDampening,
          value: fx.staticDampeningStrength.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.staticDampening.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.effectDynamicDampening,
          tooltip: l10n.helpEffectDynamicDampening,
          value: fx.dynamicDampeningStrength.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.dynamicDampening.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
      ],
    );
  }
}
