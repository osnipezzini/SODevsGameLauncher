import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';

import '../../../../l10n/app_localizations.dart';
import '../../utils/monitor_window_helper.dart';
import '../widgets/chart_controls/chart_tool_btn.dart';
import '../widgets/torque_chart.dart';

class TorqueChartContainer extends StatefulWidget {
  final int currentTorque;

  const TorqueChartContainer({super.key, required this.currentTorque});

  @override
  State<TorqueChartContainer> createState() => _TorqueChartContainerState();
}

class _TorqueChartContainerState extends State<TorqueChartContainer> {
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

    return Container(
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
              currentValue: widget.currentTorque,
              isVertical: _isVertical,
              label: _isVertical
                  ? l10n.monitorTorqueVertical
                  : l10n.monitorTorqueHorizontal,
            ),
          ),
        ],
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
                onTap: () => MonitorWindowHelper.open(context, _isVertical),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
