import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/core/models/log_entry.dart';
import 'package:intl/intl.dart';

class LogItem extends StatelessWidget {
  final LogEntry log;

  const LogItem({super.key, required this.log});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final timeStr = DateFormat('HH:mm:ss').format(log.timestamp);
    final levelStr = log.level.toString().split('.').last.toUpperCase();

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: RichText(
        text: TextSpan(
          style: const TextStyle(fontFamily: 'JetBrains Mono', fontSize: 12),
          children: [
            TextSpan(
              text: "[$timeStr] ",
              style: TextStyle(color: colors.textDim),
            ),
            TextSpan(
              text: "[$levelStr] ",
              style: TextStyle(
                color: _getLogLevelColor(log.level),
                fontWeight: FontWeight.bold,
              ),
            ),
            TextSpan(
              text: log.message,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  Color _getLogLevelColor(LogLevel level) {
    switch (level) {
      case LogLevel.error:
        return Colors.redAccent;
      case LogLevel.warning:
        return Colors.orangeAccent;
      case LogLevel.debug:
        return Colors.blueAccent;
      default:
        return Colors.greenAccent;
    }
  }
}
