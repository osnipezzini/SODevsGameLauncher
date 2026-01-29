import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_frontend/shared_frontend.dart';
import '../../../shared/state/hardware_state.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/monitor_control_card.dart';
import 'widgets/indicators/torque_indicator.dart';
import 'widgets/torque_chart.dart';
import 'widgets/analog_monitor.dart';
import 'widgets/buttons_grid.dart';
import 'widgets/chart_controls/chart_tool_btn.dart';
import 'widgets/wheel_visual.dart';

class MonitorPage extends StatefulWidget {
  const MonitorPage({super.key});

  @override
  State<MonitorPage> createState() => _MonitorPageState();
}

class _MonitorPageState extends State<MonitorPage> {
  bool _isVertical = false;
  bool _isExpanded = false;

  void _toggleOrientation() {
    setState(() {
      _isVertical = !_isVertical;
    });
  }

  void _toggleExpanded() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Consumer<HardwareState>(
        builder: (context, hwState, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Top Row: Wheel Visual and Controls
                Row(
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
                            effectStrength:
                                hwState.fx?.totalEffectStrength ?? 100,
                          ),
                          const SizedBox(height: 12),
                          MonitorControlCard(
                            isConnected: hwState.isConnected,
                            ffbEnabled: hwState.hw?.forceEnabled == 1,
                            onFfbToggle: (val) {
                              hwState.updateHardwareSetting(7, val ? 1 : 0);
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Realtime Data Section (Below Top Row)
                Text(
                  l10n.realtimeData.toUpperCase(),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: colors.textDim,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AnalogMonitor(
                        adcValues: hwState.status.adc,
                        pinModes: hwState.gpio?.pinMode ?? [],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: ButtonsGrid(buttonsMask: hwState.status.buttons),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Charts Section
                Container(
                  decoration: BoxDecoration(
                    color: colors.bgCard,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: colors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      _buildChartHeader(context, colors, l10n),
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        height: _isExpanded ? 400 : 180,
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: TorqueChart(
                          currentValue: hwState.status.torque,
                          isVertical: _isVertical,
                          label: _isVertical
                              ? l10n.monitorTorqueVertical
                              : l10n.monitorTorqueHorizontal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildChartHeader(
    BuildContext context,
    AppColors colors,
    AppLocalizations l10n,
  ) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            l10n.monitorTorqueTitle.toUpperCase(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: colors.textDim,
              letterSpacing: 1.0,
            ),
          ),
          Row(
            children: [
              ChartToolBtn(
                icon: _isVertical ? Icons.unfold_more : Icons.unfold_less,
                label: _isVertical
                    ? l10n.monitorOrientationVertical
                    : l10n.monitorOrientationHorizontal,
                onTap: _toggleOrientation,
              ),
              const SizedBox(width: 8),
              ChartToolBtn(
                icon: _isExpanded ? Icons.expand_less : Icons.expand_more,
                label: _isExpanded ? l10n.monitorCollapse : l10n.monitorExpand,
                onTap: _toggleExpanded,
              ),
              const SizedBox(width: 8),
              ChartToolBtn(
                icon: Icons.open_in_new,
                label: l10n.monitorPopout,
                onTap: () async {
                  final url = Uri.parse(
                    '${Uri.base.toString().split('#')[0]}#/monitor-popout',
                  );
                  // On Desktop, force Dialog to avoid opening file explorer
                  if (kIsWeb && await canLaunchUrl(url)) {
                    await launchUrl(url, webOnlyWindowName: 'FFBeast Monitor');
                  } else {
                    if (context.mounted) {
                      showDialog(
                        context: context,
                        builder: (context) => Consumer<HardwareState>(
                          builder: (context, state, _) => Dialog.fullscreen(
                            backgroundColor: Colors.black.withValues(
                              alpha: 0.95,
                            ),
                            child: Column(
                              children: [
                                AppBar(
                                  backgroundColor: Colors.transparent,
                                  elevation: 0,
                                  title: Text(l10n.monitorPopout),
                                  leading: IconButton(
                                    icon: const Icon(Icons.close),
                                    onPressed: () => Navigator.pop(context),
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.all(32),
                                    child: TorqueChart(
                                      currentValue: state.status.torque,
                                      isVertical: _isVertical,
                                      label: _isVertical
                                          ? l10n.monitorTorqueVertical
                                          : l10n.monitorTorqueHorizontal,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  }
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
