import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';

class InputsPage extends StatelessWidget {
  const InputsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          final adc = hwState.status.adc;
          final gpio = hwState.gpio;

          final activeIndices = [0, 1, 2, 3, 4, 5].where((i) {
            if (i < 3) return true;
            if (gpio != null && i < gpio.pinMode.length) {
              return gpio.pinMode[i] == 2; // Analog mode
            }
            return false;
          }).toList();

          return SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ConfigSection(
                  title: l10n.tabsInputs,
                  children: [
                    Wrap(
                      spacing: 24,
                      runSpacing: 24,
                      children: activeIndices.map((axisIdx) {
                        final value = (axisIdx < adc.length) ? adc[axisIdx] : 0;
                        final label = axisIdx < 3
                            ? "R${['X', 'Y', 'Z'][axisIdx]}"
                            : "GPIO $axisIdx";

                        return SizedBox(
                          width: 450,
                          child: AxisMappingCard(
                            label: label,
                            liveValue: value.toDouble(),
                            onEdit: () {
                              // TODO: Open mapping modal
                            },
                            onNameChanged: (val) {
                              // TODO: Update name
                            },
                            showCalibration: axisIdx < 3,
                            labelMin: l10n.axisMin,
                            labelMax: l10n.axisMax,
                            labelSmoothing: l10n.axisSmoothing,
                            labelInvert: l10n.axisInvert,
                            helpAxisMin: l10n.helpPositionSmoothing,
                            helpAxisMax: l10n.helpPositionSmoothing,
                          ),
                        );
                      }).toList(),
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
