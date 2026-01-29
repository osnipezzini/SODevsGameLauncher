import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'maintenance/recalibrate_button.dart';
import 'maintenance/dfu_button.dart';
import 'maintenance/factory_reset_button.dart';

class MaintenanceCard extends StatelessWidget {
  final double? width;
  const MaintenanceCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;

    return ConfigSection(
      title: l10n.toolsMaintenance,
      width: width,
      children: [
        Text(
          l10n.toolsMaintenanceDesc,
          style: fonts.labelSmall?.copyWith(color: colors.textDim),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: RecalibrateButton(onPressed: () {}),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: DfuButton(onPressed: () {}),
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: FactoryResetButton(onPressed: () {}),
        ),
      ],
    );
  }
}
