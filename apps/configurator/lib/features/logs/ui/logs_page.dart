import 'package:configurator/services/log_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/widgets/base_card.dart';
import 'widgets/log_item.dart';

class LogsPage extends StatefulWidget {
  const LogsPage({super.key});

  @override
  State<LogsPage> createState() => _LogsPageState();
}

class _LogsPageState extends State<LogsPage> {
  bool autoScroll = true;
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final logService = context.read<LogService>();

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
              itemCount: logService.logs.length,
              itemBuilder: (context, index) {
                return LogItem(log: logService.logs.elementAt(index));
              },
            ),
          ),
        ),
      ),
    );
  }
}
