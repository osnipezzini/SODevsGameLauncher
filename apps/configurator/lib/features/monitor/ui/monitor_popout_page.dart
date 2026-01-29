import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/state/hardware_state.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/torque_chart.dart';

class MonitorPopoutPage extends StatelessWidget {
  const MonitorPopoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          return Padding(
            padding: const EdgeInsets.all(32),
            child: TorqueChart(
              currentValue: hwState.status.torque,
              isVertical: false, // Default to horizontal for popout
              label: l10n.monitorTorqueHorizontal,
            ),
          );
        },
      ),
    );
  }
}
