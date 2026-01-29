import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'axis_mapping_dialog.dart';

class InputsSection extends StatelessWidget {
  const InputsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final adc = hwState.status.adc;
    final gpio = hwState.gpio;

    final activeIndices = [0, 1, 2, 3, 4, 5, 6, 7].where((i) {
      if (i < 3) return true;
      if (gpio != null && i < gpio.pinMode.length) {
        return gpio.pinMode[i] == 2; // Analog mode
      }
      return false;
    }).toList();

    return LayoutBuilder(
      builder: (context, constraints) {
        // Calculate available width inside the ConfigSection (assuming 24px padding inside ConfigSection + 24px padding outside in Page)
        // Wait, ConfigSection has padding. We should account for that.
        // Actually, let's keep it simple. If constraints.maxWidth is large, split.
        // The constraints here are from the parent (inside SingleChildScrollView).
        // Since we are inside a scroll view, maxWidth might be the screen width.

        final double availableWidth = constraints.maxWidth;
        // ConfigSection applies 24px padding internally. So 48px total horizontal padding.
        final double contentWidth = availableWidth - 48;

        final double actualCardWidth = (availableWidth > 800)
            ? (contentWidth - 24) / 2
            : contentWidth;

        return ConfigSection(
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
                  width: actualCardWidth,
                  child: AxisMappingCard(
                    index: axisIdx,
                    label: label,
                    liveValue: value.toDouble(),
                    onEdit: () {
                      showDialog(
                        context: context,
                        builder: (ctx) => AxisMappingDialog(label: label),
                      );
                    },
                    onNameChanged: (val) {},
                    showCalibration: axisIdx < 3,
                    labelMin: l10n.axisMin,
                    labelMax: l10n.axisMax,
                    labelSmoothing: l10n.axisSmoothing,
                    labelInvert: l10n.axisInvert,
                    helpAxisMin: l10n.helpAxisMin,
                    helpAxisMax: l10n.helpAxisMax,
                    helpSmoothing: l10n.helpAxisSmoothing,
                    helpInvert: l10n.helpAxisInvert,
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }
}
