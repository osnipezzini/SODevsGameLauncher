import 'dart:convert';
import 'dart:io';

import 'package:desktop_multi_window/desktop_multi_window.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/app_localizations.dart';
import '../../../shared/state/hardware_state.dart';
import '../ui/widgets/torque_chart.dart';

class MonitorWindowHelper {
  static Future<void> open(BuildContext context, bool isVertical) async {
    final l10n = AppLocalizations.of(context)!;

    if (!kIsWeb &&
        (Platform.isWindows || Platform.isLinux || Platform.isMacOS)) {
      final allWindows = await WindowController.getAll();
      for (final win in allWindows) {
        try {
          final args = jsonDecode(win.arguments) as Map<String, dynamic>;
          if (args['type'] == 'monitor_popout') {
            await win.show();
            return;
          }
        } catch (_) {
          // ignore empty or invalid json
        }
      }

      final window = await WindowController.create(
        WindowConfiguration(
          arguments: jsonEncode({
            'type': 'monitor_popout',
            'isVertical': isVertical,
          }),
        ),
      );
      window.show();
      return;
    }

    final url = Uri.parse(
      '${Uri.base.toString().split('#')[0]}#/monitor-popout',
    );
    // On Web or fallback
    if (kIsWeb && await canLaunchUrl(url)) {
      await launchUrl(url, webOnlyWindowName: 'FFBeast Monitor');
    } else {
      if (context.mounted) {
        showDialog(
          context: context,
          builder: (context) => Consumer<HardwareState>(
            builder: (context, state, _) => Dialog.fullscreen(
              backgroundColor: Colors.black.withValues(alpha: 0.95),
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
                        isVertical: isVertical,
                        label: isVertical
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
  }
}
