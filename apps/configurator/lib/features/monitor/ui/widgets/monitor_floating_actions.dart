import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import '../../../../shared/state/hardware_state.dart';
import '../../../../l10n/app_localizations.dart';

class MonitorFloatingActions extends StatelessWidget {
  const MonitorFloatingActions({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final l10n = AppLocalizations.of(context)!;

    return Consumer<HardwareState>(
      builder: (context, hwState, _) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _FloatingAction(
              icon: Icons.save,
              label: l10n.save,
              color: Colors.green,
              onPressed: hwState.isConnected
                  ? () => hwState.saveToEeprom()
                  : null,
            ),
            const SizedBox(height: 12),
            _FloatingAction(
              icon: Icons.center_focus_strong,
              label: l10n.resetCenter,
              color: colors.accent,
              onPressed: hwState.isConnected
                  ? () => hwState.resetCenter()
                  : null,
            ),
            const SizedBox(height: 12),
            _FloatingAction(
              icon: Icons.restart_alt,
              label: l10n.reboot,
              color: Colors.orange,
              onPressed: hwState.isConnected ? () => hwState.reboot() : null,
            ),
          ],
        );
      },
    );
  }
}

class _FloatingAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback? onPressed;

  const _FloatingAction({
    required this.icon,
    required this.label,
    required this.color,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final bool enabled = onPressed != null;

    return Tooltip(
      message: label,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: enabled ? color.withValues(alpha: 0.1) : Colors.white10,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: enabled ? color.withValues(alpha: 0.4) : Colors.white10,
                width: 1.5,
              ),
              boxShadow: enabled
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.2),
                        blurRadius: 12,
                        spreadRadius: 2,
                      ),
                    ]
                  : null,
            ),
            child: Icon(
              icon,
              size: 20,
              color: enabled ? color : Colors.white24,
            ),
          ),
        ),
      ),
    );
  }
}
