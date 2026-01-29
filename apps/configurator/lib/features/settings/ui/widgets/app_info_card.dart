import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/settings_state.dart';

class AppInfoCard extends StatelessWidget {
  final double? width;
  const AppInfoCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsState>();

    return ConfigSection(
      title: l10n.appInfo,
      width: width,
      children: [
        ThemedInfoRow(label: l10n.settingsVersion, value: settings.appVersion),
        ThemedInfoRow(label: "Controller SDK", value: settings.sdkVersion),
        ThemedInfoRow(label: l10n.settingsBuildDate, value: settings.buildDate),
        const Divider(height: 32, color: Colors.white10),
        ThemedInfoRow(label: l10n.appDeveloper, value: settings.developer),
        ThemedInfoRow(label: l10n.appContact, value: settings.contact),
      ],
    );
  }
}
