import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import '../../../shared/state/hardware_state.dart';
import '../../../l10n/app_localizations.dart';
import '../../../shared/utils/window_utils.dart';
import 'widgets/torque_chart.dart';
import 'widgets/chart_controls/monitor_tool_button.dart';

class MonitorPopoutPage extends StatefulWidget {
  final Map<String, dynamic> arguments;
  const MonitorPopoutPage({super.key, this.arguments = const {}});

  @override
  State<MonitorPopoutPage> createState() => _MonitorPopoutPageState();
}

class _MonitorPopoutPageState extends State<MonitorPopoutPage> {
  bool _isVertical = false;
  bool _isAlwaysOnTop = false;

  @override
  void initState() {
    super.initState();
    _isVertical = widget.arguments['isVertical'] ?? false;

    // Set title on launch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      WindowUtils.setTitle('FFBeast Monitor');
    });
  }

  void _toggleOrientation() {
    setState(() {
      _isVertical = !_isVertical;
    });
  }

  void _toggleAlwaysOnTop() async {
    setState(() {
      _isAlwaysOnTop = !_isAlwaysOnTop;
    });
    await WindowUtils.setAlwaysOnTop(_isAlwaysOnTop);
  }

  void _closeWindow() async {
    await WindowUtils.closeWindow();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;
    final hwState = context.watch<HardwareState>();

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 40, 16, 16),
            child: TorqueChart(
              currentValue: hwState.status.torque,
              isVertical: _isVertical,
              label: _isVertical
                  ? l10n.monitorTorqueVertical
                  : l10n.monitorTorqueHorizontal,
            ),
          ),
          // Tool Bar
          Positioned(
            top: 8,
            right: 8,
            left: 8,
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "FFBEAST MONITOR",
                    style: TextStyle(
                      color: colors.textDim,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                MonitorToolButton(
                  icon: _isAlwaysOnTop
                      ? Icons.push_pin
                      : Icons.push_pin_outlined,
                  active: _isAlwaysOnTop,
                  onPressed: _toggleAlwaysOnTop,
                  tooltip: "Always on top",
                ),
                const SizedBox(width: 8),
                MonitorToolButton(
                  icon: _isVertical
                      ? Icons.stay_current_portrait
                      : Icons.stay_current_landscape,
                  onPressed: _toggleOrientation,
                  tooltip: _isVertical ? "Horizontal" : "Vertical",
                ),
                const SizedBox(width: 8),
                MonitorToolButton(
                  icon: Icons.close,
                  onPressed: _closeWindow,
                  tooltip: "Close",
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
