import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../shared/state/hardware_state.dart';
import 'widgets/monitor_floating_actions.dart';
import 'widgets/monitor_realtime_section.dart';
import 'widgets/monitor_top_section.dart';
import 'widgets/torque_chart_container.dart';

class MonitorPage extends StatelessWidget {
  const MonitorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                MonitorTopSection(hwState: hwState),
                const SizedBox(height: 24),
                MonitorRealtimeSection(
                  adcValues: hwState.status.adc,
                  pinModes: hwState.gpio?.pinMode ?? [],
                  buttonsMask: hwState.status.buttons,
                ),
                const SizedBox(height: 16),
                TorqueChartContainer(currentTorque: hwState.status.torque),
              ],
            ),
          );
        },
      ),
      floatingActionButton: const MonitorFloatingActions(),
    );
  }
}
