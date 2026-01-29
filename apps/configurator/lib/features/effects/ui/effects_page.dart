import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class EffectsPage extends StatelessWidget {
  const EffectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          final fx = hwState.fx;
          if (fx == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              children: [
                // General Section
                ConfigSection(
                  title: l10n.groupGeneral,
                  width: 400,
                  children: [
                    ThemedSlider(
                      label: l10n.effectMotionRange,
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
                ),

                // Soft Stop Section
                ConfigSection(
                  title: l10n.groupSoftStop,
                  width: 400,
                  children: [
                    ThemedSlider(
                      label: l10n.effectSoftStopStrength,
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
                ),

                // Dampening Section
                ConfigSection(
                  title: l10n.groupDampening,
                  width: 400,
                  children: [
                    ThemedSlider(
                      label: l10n.effectIntegratedSpring,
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
                ),

                // DirectX Section
                ConfigSection(
                  title: l10n.groupDirectX,
                  width: 400,
                  children: [
                    ThemedSlider(
                      label: l10n.effectDxConstant,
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
                      value: fx.directXConstantDirection == 1,
                      onChanged: (val) {
                        hwState.updateHardwareSetting(
                          HardwareSettingId.directXConstantDirection.value,
                          val ? 1 : 0,
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
