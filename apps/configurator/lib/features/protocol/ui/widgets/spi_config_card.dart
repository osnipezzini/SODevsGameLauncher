import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'spi/spi_mode_selector.dart';
import 'spi/spi_latch_selector.dart';
import 'spi/spi_delay_slider.dart';
import 'spi/spi_pulse_slider.dart';

class SpiConfigCard extends StatelessWidget {
  const SpiConfigCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();
    final gpio = hwState.gpio;

    if (gpio == null) return const SizedBox.shrink();
    if (gpio.extensionMode < 1 || gpio.extensionMode > 5) {
      return const SizedBox.shrink();
    }

    return ConfigSection(
      title: l10n.groupSPI,
      width: 824, // Spans two columns if possible
      children: const [
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            SpiModeSelector(),
            SpiLatchSelector(),
            SpiDelaySlider(),
            SpiPulseSlider(),
          ],
        ),
      ],
    );
  }
}
