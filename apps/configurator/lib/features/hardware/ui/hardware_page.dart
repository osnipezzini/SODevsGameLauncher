import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class HardwarePage extends StatelessWidget {
  const HardwarePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          final hw = hwState.hw;
          if (hw == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              children: [
                // Motor & Power
                ConfigSection(
                  title: l10n.groupMotor,
                  width: 400,
                  children: [
                    ThemedSwitch(
                      label: l10n.labelsFfbActive,
                      tooltip: l10n.helpDebugTorque, // Placeholder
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
                ),

                // Precision & Filtering
                ConfigSection(
                  title: l10n.hwAdvanced,
                  width: 400,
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
                ),

                // Mechanical Setup
                ConfigSection(
                  title: l10n.hwMechConfig,
                  width: 400,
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
                ),

                // Calibration
                ConfigSection(
                  title: l10n.hwCalibration,
                  width: 400,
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
                ),

                // PID Controller
                ConfigSection(
                  title: l10n.groupPID,
                  width: 400,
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
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
