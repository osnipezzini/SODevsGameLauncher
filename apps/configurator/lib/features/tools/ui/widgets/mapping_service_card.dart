import 'package:flutter/material.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';

class MappingServiceCard extends StatelessWidget {
  final double? width;
  const MappingServiceCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;

    return ConfigSection(
      title: l10n.toolsMappingService,
      width: width,
      children: [
        Text(
          l10n.toolsMappingDesc,
          style: fonts.labelSmall?.copyWith(color: colors.textDim),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Text(
              "${l10n.statusLabel}: ",
              style: fonts.labelSmall?.copyWith(color: colors.textDim),
            ),
            ThemedBadge(
              label: l10n.statusServiceActive,
              color: Colors.green.withValues(alpha: 0.1),
              textColor: Colors.green,
            ),
          ],
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: colors.accent.withValues(alpha: 0.2),
            foregroundColor: colors.accent,
            side: BorderSide(color: colors.accent),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Text(l10n.stopService),
        ),
      ],
    );
  }
}
