import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:configurator/shared/widgets/masonry_layout.dart';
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

          return LayoutBuilder(
            builder: (context, constraints) {
              const double padding = 24.0;
              const double spacing = 24.0;
              const double minCardWidth = 400.0;

              final double availableWidth =
                  constraints.maxWidth - (padding * 2);

              // Calculate number of columns
              // If available width is 800+, we can technically fit 2 cards of 400.
              // But we have spacing.
              // 2 columns: 2*w + spacing = available
              // w = (available - spacing)/2
              // if w >= minCardWidth -> OK.

              int columns = (availableWidth / minCardWidth).floor();
              if (columns < 1) columns = 1;

              return SingleChildScrollView(
                padding: const EdgeInsets.all(padding),
                child: MasonryLayout(
                  columns: columns,
                  spacing: spacing,
                  children: [
                    const MotorPowerCard(),
                    const PrecisionFilteringCard(),
                    const MechanicalSetupCard(),
                    const CalibrationCard(),
                    const PidControllerCard(),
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
