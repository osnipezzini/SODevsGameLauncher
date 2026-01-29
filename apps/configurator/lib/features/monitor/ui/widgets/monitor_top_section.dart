import 'package:flutter/material.dart';

import '../../../../core/models/hardware/hardware_setting_id.dart';
import '../../../../shared/state/hardware_state.dart';
import 'indicators/torque_indicator.dart';
import 'monitor_control_card.dart';
import 'wheel_visual.dart';

class MonitorTopSection extends StatelessWidget {
  final HardwareState hwState;

  const MonitorTopSection({super.key, required this.hwState});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: WheelVisual(
            position: hwState.status.position,
            motionRange: hwState.fx?.motionRange ?? 900,
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          flex: 1,
          child: Column(
            children: [
              TorqueIndicator(
                torque: hwState.status.torque,
                powerLimit: hwState.hw?.powerLimit ?? 100,
                effectStrength: hwState.fx?.totalEffectStrength ?? 100,
              ),
              const SizedBox(height: 12),
              MonitorControlCard(
                isConnected: hwState.isConnected,
                ffbEnabled: hwState.hw?.forceEnabled == 1,
                onFfbToggle: (val) {
                  hwState.updateHardwareSetting(
                    HardwareSettingId.forceEnabled.value,
                    val ? 1 : 0,
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
