import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class EffectsSoftStopCard extends StatelessWidget {
  const EffectsSoftStopCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final fx = hwState.fx;

    if (fx == null) return const SizedBox.shrink();

    return ConfigSection(
      title: l10n.groupSoftStop,
      width: 400,
      children: [
        ThemedSlider(
          label: l10n.effectSoftStopStrength,
          tooltip: l10n.helpEffectSoftStopStrength,
          value: fx.softStopStrength.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.softStopStrength.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.effectSoftStopRange,
          tooltip: l10n.helpEffectSoftStopRange,
          value: fx.softStopRange.toDouble(),
          suffix: "°",
          max: 255,
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.softStopRange.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
        const SizedBox(height: 16),
        ThemedSlider(
          label: l10n.effectSoftStopDampening,
          tooltip: l10n.helpEffectSoftStopDampening,
          value: fx.softStopDampeningStrength.toDouble(),
          suffix: "%",
          onChangeEnd: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.softStopDampening.value,
              val.toInt(),
            );
          },
          onChanged: (val) {},
        ),
      ],
    );
  }
}
