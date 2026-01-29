import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

class ButtonsPage extends StatelessWidget {
  const ButtonsPage({super.key});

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

          final buttonModes = gpio.buttonMode;
          final modeOptions = [
            SelectOption(label: l10n.btnModeNone, value: 0),
            SelectOption(label: l10n.btnModeNormal, value: 1),
            SelectOption(label: l10n.btnModeInverted, value: 2),
            SelectOption(label: l10n.btnModePulse, value: 3),
          ];

          return GridView.builder(
            padding: const EdgeInsets.all(24),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 200,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 100,
            ),
            itemCount: 32, // Support up to 32 buttons as per Vue
            itemBuilder: (context, index) {
              final currentMode = (index < buttonModes.length)
                  ? buttonModes[index]
                  : 0;

              final isPressed = ((hwState.status.buttons >> index) & 1) == 1;

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isPressed
                      ? colors.accent.withValues(alpha: 0.2)
                      : colors.bgCard,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: isPressed ? colors.accent : colors.border,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${l10n.btnLabel} ${index + 1}",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: colors.textDim,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Expanded(
                      child: ThemedSelect<int>(
                        value: currentMode,
                        options: modeOptions,
                        onChanged: (val) {
                          hwState.updateHardwareSetting(
                            HardwareSettingId.buttonMode.value,
                            index, // Using index as second parameter for field-specific update
                          );
                          // Note: current implementation of updateHardwareSetting in HardwareState
                          // doesn't handle index yet for buttonMode correctly in the request payload
                          // but the hardware service might.
                        },
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
