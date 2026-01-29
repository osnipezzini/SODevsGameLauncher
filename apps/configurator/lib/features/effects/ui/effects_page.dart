import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'widgets/effects_general_card.dart';
import 'widgets/effects_soft_stop_card.dart';
import 'widgets/effects_dampening_card.dart';
import 'widgets/effects_directx_card.dart';

class EffectsPage extends StatelessWidget {
  const EffectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          if (hwState.fx == null) {
            return const Center(child: CircularProgressIndicator());
          }

          return const SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Wrap(
              spacing: 24,
              runSpacing: 24,
              children: [
                EffectsGeneralCard(),
                EffectsSoftStopCard(),
                EffectsDampeningCard(),
                EffectsDirectXCard(),
              ],
            ),
          );
        },
      ),
    );
  }
}
