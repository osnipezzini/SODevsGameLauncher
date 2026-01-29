import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/license_state.dart';

class LicenseActivationCard extends StatelessWidget {
  const LicenseActivationCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final licenseState = context.watch<LicenseState>();
    final serialKey = licenseState.serialKey;

    return ConfigSection(
      title: l10n.licenseActivation,
      children: [
        Text(
          l10n.licenseSerialPlaceholderDesc,
          style: TextStyle(color: colors.textDim, fontSize: 14),
        ),
        const SizedBox(height: 16),
        ThemedInput(
          placeholder: l10n.licenseSerialPlaceholder,
          value: serialKey == "0000000000000000" ? "" : serialKey,
          onChanged: (val) {
            licenseState.setSerialKey(val);
          },
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              flex: 2,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.accent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  l10n.buttonsActivate,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(l10n.buttonsImport),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
