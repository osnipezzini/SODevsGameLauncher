import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'widgets/motor_power_card.dart';
import 'widgets/precision_filtering_card.dart';
import 'widgets/mechanical_setup_card.dart';
import 'widgets/calibration_card.dart';
import 'widgets/pid_controller_card.dart';

class HardwarePage extends StatelessWidget {
  const HardwarePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          if (hwState.hw == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return const SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              children: [
                MotorPowerCard(),
                PrecisionFilteringCard(),
                MechanicalSetupCard(),
                CalibrationCard(),
                PidControllerCard(),
              ],
            ),
          );
        },
      ),
    );
  }
}
