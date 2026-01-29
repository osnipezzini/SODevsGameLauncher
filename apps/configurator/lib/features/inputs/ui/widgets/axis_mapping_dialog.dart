import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';

class AxisMappingDialog extends StatelessWidget {
  final String label;

  const AxisMappingDialog({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;

    return AlertDialog(
      backgroundColor: colors.bgCard,
      title: Text("${l10n.axisEditMapping}: $label", style: fonts.titleLarge),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Advanced curve mapping is under development.",
            style: TextStyle(color: colors.textDim),
          ),
          const SizedBox(height: 16),
          Container(
            height: 150,
            color: Colors.black12,
            child: Center(
              child: Icon(Icons.show_chart, size: 48, color: colors.textDim),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.save),
        ),
      ],
    );
  }
}
