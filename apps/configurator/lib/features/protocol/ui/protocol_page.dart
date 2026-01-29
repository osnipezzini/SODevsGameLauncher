import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'widgets/extension_mode_card.dart';
import 'widgets/spi_config_card.dart';
import 'widgets/protocol_info_card.dart';

class ProtocolPage extends StatelessWidget {
  const ProtocolPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          if (hwState.gpio == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return const SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 24,
                  runSpacing: 24,
                  children: [ExtensionModeCard(), SpiConfigCard()],
                ),
                SizedBox(height: 24),
                ProtocolInfoCard(),
              ],
            ),
          );
        },
      ),
    );
  }
}
