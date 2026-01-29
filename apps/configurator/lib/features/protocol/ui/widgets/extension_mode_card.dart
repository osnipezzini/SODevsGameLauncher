import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/core/models/hardware/hardware_setting_id.dart';

import 'package:configurator/core/enums/extension_mode.dart';

class ExtensionModeCard extends StatelessWidget {
  const ExtensionModeCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final gpio = hwState.gpio;

    if (gpio == null) return const SizedBox.shrink();

    final currentMode = ExtensionMode.fromValue(gpio.extensionMode);

    final modeOptions = ExtensionMode.values.map((mode) {
      String label;
      switch (mode) {
        case ExtensionMode.none:
          label = l10n.modeNone;
          break;
        case ExtensionMode.spiCustom:
          label = l10n.modeSpiCustom;
          break;
        case ExtensionMode.spi3xCD4021:
          label = l10n.modeSpi3xCD4021;
          break;
        case ExtensionMode.spi3xSN74HC165:
          label = l10n.modeSpi3xSN74HC165;
          break;
        case ExtensionMode.spiTmStyle:
          label = l10n.modeSpiTmStyle;
          break;
        case ExtensionMode.spiVPC:
          label = l10n.modeSpiVPC;
          break;
      }
      return SelectOption(label: label, value: mode.value);
    }).toList();

    return ConfigSection(
      title: l10n.groupExtension,
      width: 400,
      children: [
        ThemedSelect<int>(
          label: l10n.settingsExtMode,
          value: currentMode.value,
          options: modeOptions,
          onChanged: (val) {
            hwState.updateHardwareSetting(
              HardwareSettingId.extensionMode.value,
              val,
            );
          },
        ),
      ],
    );
  }
}
