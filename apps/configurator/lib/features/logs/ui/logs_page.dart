import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/widgets/base_card.dart';

class LogsPage extends StatefulWidget {
  const LogsPage({super.key});

  @override
  State<LogsPage> createState() => _LogsPageState();
}

class _LogsPageState extends State<LogsPage> {
  bool autoScroll = true;
  final ScrollController _scrollController = ScrollController();

  // Mock logs for demonstration
  final List<Map<String, String>> logs = [
    {
      "time": "10:24:01",
      "level": "info",
      "message": "FFBeast Configurator started",
    },
    {
      "time": "10:24:02",
      "level": "info",
      "message": "Searching for ODrive on /dev/ttyACM0...",
    },
    {
      "time": "10:24:05",
      "level": "info",
      "message": "Connected to ODrive v3.6",
    },
    {
      "time": "10:24:06",
      "level": "debug",
      "message": "Hardware polling rate: 100Hz",
    },
    {
      "time": "10:25:12",
      "level": "warn",
      "message": "High motor temperature detected: 42°C",
    },
    {"time": "10:26:00", "level": "info", "message": "Effect settings synced"},
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: BaseCard(
          title: "${l10n.tabsLogs} (Live)",
          expand: true,
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.labelsAutoScroll,
                style: TextStyle(color: colors.textDim, fontSize: 12),
              ),
              Checkbox(
                value: autoScroll,
                onChanged: (val) => setState(() => autoScroll = val ?? true),
                activeColor: colors.accent,
              ),
              const SizedBox(width: 8),
              TextButton(onPressed: () {}, child: Text(l10n.buttonsClear)),
              TextButton(onPressed: () {}, child: Text(l10n.buttonsExport)),
            ],
          ),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.black26,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.white10),
            ),
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: logs.length,
              itemBuilder: (context, index) {
                final log = logs[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontFamily: 'JetBrains Mono',
                        fontSize: 12,
                      ),
                      children: [
                        TextSpan(
                          text: "[${log['time']}] ",
                          style: TextStyle(color: colors.textDim),
                        ),
                        TextSpan(
                          text: "[${log['level']?.toUpperCase()}] ",
                          style: TextStyle(
                            color: _getLogLevelColor(log['level']!),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextSpan(
                          text: log['message'],
                          style: const TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Color _getLogLevelColor(String level) {
    switch (level) {
      case 'error':
        return Colors.redAccent;
      case 'warn':
        return Colors.orangeAccent;
      case 'debug':
        return Colors.blueAccent;
      default:
        return Colors.greenAccent;
    }
  }
}
