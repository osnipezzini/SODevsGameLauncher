import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class PinsPage extends StatelessWidget {
  const PinsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          final gpio = hwState.gpio;
          if (gpio == null) {
            return const Center(child: CircularProgressIndicator());
          }

          final pinModes = gpio.pinMode;
          final modeOptions = [
            SelectOption(label: l10n.pinModeNone, value: 0),
            SelectOption(label: l10n.pinModeGPIO, value: 1),
            SelectOption(label: l10n.pinModeAnalog, value: 2),
            SelectOption(label: l10n.pinModeSpiCs, value: 3),
            SelectOption(label: l10n.pinModeSpiSck, value: 4),
            SelectOption(label: l10n.pinModeSpiMiso, value: 5),
            SelectOption(label: l10n.pinModeEnableEffects, value: 6),
            SelectOption(label: l10n.pinModeCenterReset, value: 7),
            SelectOption(label: l10n.pinModeBrakingPwm, value: 8),
            SelectOption(label: l10n.pinModeEffectLed, value: 9),
            SelectOption(label: l10n.pinModeReboot, value: 10),
          ];

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConfigSection(
              title: l10n.tabsPins,
              children: [
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: List.generate(10, (index) {
                    final currentMode = (index < pinModes.length)
                        ? pinModes[index]
                        : 0;

                    return Container(
                      width: 400,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: colors.border.withValues(alpha: 0.5),
                        ),
                      ),
                      child: Row(
                        children: [
                          ThemedBadge(
                            label: "PIN $index",
                            color: colors.accent.withValues(alpha: 0.1),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: ThemedSelect<int>(
                              value: currentMode,
                              options: modeOptions,
                              onChanged: (val) {
                                hwState.updateHardwareSetting(
                                  HardwareSettingId.pinMode.value,
                                  (index << 16) | val,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
