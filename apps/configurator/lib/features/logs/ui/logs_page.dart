import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/widgets/base_card.dart';
import '../../../../services/log_service.dart';
import '../../../../core/models/log_entry.dart';
import 'widgets/log_item.dart';

class LogsPage extends StatefulWidget {
  const LogsPage({super.key});

  @override
  State<LogsPage> createState() => _LogsPageState();
}

class _LogsPageState extends State<LogsPage> {
  bool autoScroll = true;
  final ScrollController _scrollController = ScrollController();
  final List<LogEntry> _logs = [];

  @override
  void initState() {
    super.initState();
    // Initialize with existing logs
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final logService = context.read<LogService>();
      setState(() {
        _logs.addAll(logService.logs);
      });

      // Listen to new logs
      logService.logStream.listen((entry) {
        if (!mounted) return;
        setState(() {
          _logs.add(entry);
        });
        if (autoScroll) {
          // Scroll to bottom after frame
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (_scrollController.hasClients) {
              _scrollController.jumpTo(
                _scrollController.position.maxScrollExtent,
              );
            }
          });
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    // We access it here to get the service, but the listener is in initState.
    // We don't watch() because we are managing the list state locally from the stream.
    // Actually, listening to stream inside build via StreamBuilder is cleaner, but we want to append to a list
    // and keep history even if stream events are momentary. The service keeps history though.
    // So we could just watch the service if it was a ChangeNotifier, but it is not.

    // For clearing, we need access to service.
    // We already have context.read in callbacks.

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
              TextButton(
                onPressed: () {
                  context.read<LogService>().clearLogs();
                  setState(() {
                    _logs.clear();
                  });
                },
                child: Text(l10n.buttonsClear),
              ),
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
              itemCount: _logs.length,
              itemBuilder: (context, index) {
                return LogItem(log: _logs[index]);
              },
            ),
          ),
        ),
      ),
    );
  }
}
