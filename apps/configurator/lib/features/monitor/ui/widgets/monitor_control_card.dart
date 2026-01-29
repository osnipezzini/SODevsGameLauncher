import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'status_badge.dart';

class MonitorControlCard extends StatelessWidget {
  final bool ffbEnabled;
  final bool isConnected;
  final ValueChanged<bool> onFfbToggle;

  const MonitorControlCard({
    super.key,
    required this.ffbEnabled,
    required this.isConnected,
    required this.onFfbToggle,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.bgCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(
                l10n.labelsFfbActive,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: colors.textMain,
                ),
              ),
              const SizedBox(width: 12),
              Switch(
                value: ffbEnabled,
                onChanged: onFfbToggle,
                activeThumbColor: colors.accent,
                activeTrackColor: colors.accent.withValues(alpha: 0.3),
                inactiveThumbColor: colors.textDim,
                inactiveTrackColor: Colors.white10,
              ),
            ],
          ),
          StatusBadge(isConnected: isConnected),
        ],
      ),
    );
  }
}
