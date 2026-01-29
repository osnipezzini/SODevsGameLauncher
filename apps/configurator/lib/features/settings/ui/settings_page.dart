import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/settings_state.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;
    final settings = context.watch<SettingsState>();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Wrap(
          spacing: 24,
          runSpacing: 24,
          children: [
            // UI Settings
            ConfigSection(
              title: l10n.settingsUI,
              width: 400,
              children: [
                ThemedSelect<String>(
                  label: l10n.settingsLanguage,
                  value: settings.locale.languageCode,
                  options: const [
                    SelectOption(label: 'English', value: 'en'),
                    SelectOption(label: 'Español', value: 'es'),
                    SelectOption(label: 'Português (Brasil)', value: 'pt'),
                  ],
                  onChanged: (val) {
                    settings.setLocale(val);
                  },
                ),
                const SizedBox(height: 16),
                ThemedSelect<String>(
                  label: l10n.settingsUIFont,
                  value: 'Outfit',
                  options: const [
                    SelectOption(label: 'Outfit', value: 'Outfit'),
                    SelectOption(
                      label: 'JetBrains Mono',
                      value: 'JetBrains Mono',
                    ),
                    SelectOption(label: 'System Default', value: 'system-ui'),
                  ],
                  onChanged: (val) {},
                ),
                const SizedBox(height: 16),
                ThemedSlider(
                  label: l10n.settingsFontSize,
                  value: settings.fontSize,
                  min: 12,
                  max: 24,
                  onChanged: (val) {
                    settings.setFontSize(val);
                  },
                ),
                const SizedBox(height: 24),
                Text(
                  l10n.settingsAccentColor.toUpperCase(),
                  style: fonts.labelSmall?.copyWith(
                    color: colors.textDim,
                    letterSpacing: 0.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children:
                      [
                        '#00D4FF',
                        '#E056FD',
                        '#0088FF',
                        '#00CCAA',
                        '#FFFF6B9D',
                      ].map((hex) {
                        final color = Color(
                          int.parse(hex.replaceFirst('#', '0xFF')),
                        );
                        return ThemedColorDot(
                          color: color,
                          isSelected: settings.accentColor == hex,
                          onTap: () => settings.setAccentColor(hex),
                        );
                      }).toList(),
                ),
              ],
            ),

            // Notifications
            ConfigSection(
              title: l10n.settingsNotifications,
              width: 400,
              children: [
                ThemedSelect<String>(
                  label: l10n.settingsToastPosition,
                  value: settings.toastPosition,
                  options: [
                    SelectOption(
                      label: l10n.settingsToastPositionTopRight,
                      value: 'top-right',
                    ),
                    SelectOption(
                      label: l10n.settingsToastPositionBottomRight,
                      value: 'bottom-right',
                    ),
                    SelectOption(
                      label: l10n.settingsToastPositionTopLeft,
                      value: 'top-left',
                    ),
                    SelectOption(
                      label: l10n.settingsToastPositionBottomLeft,
                      value: 'bottom-left',
                    ),
                  ],
                  onChanged: (val) {
                    settings.setToastPosition(val);
                  },
                ),
                const SizedBox(height: 16),
                ThemedSlider(
                  label: l10n.settingsToastMargin,
                  value: 20,
                  min: 10,
                  max: 100,
                  suffix: "px",
                  onChanged: (val) {},
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: [
                            Icon(
                              Icons.check_circle,
                              color: colors.bgMain,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                l10n.testToastMessage,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: colors.accent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        margin: const EdgeInsets.all(24),
                        duration: const Duration(seconds: 3),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colors.accent.withValues(alpha: 0.2),
                    foregroundColor: colors.accent,
                    side: BorderSide(color: colors.accent),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(l10n.buttonsTestToast),
                ),
              ],
            ),

            // Advanced
            ConfigSection(
              title: l10n.settingsAdvanced,
              width: 400,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.settingsMinLogLevel,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            l10n.settingsMinLogLevelDesc,
                            style: TextStyle(
                              color: colors.textDim,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    SizedBox(
                      width: 120,
                      child: ThemedSelect<int>(
                        value: 3,
                        options: const [
                          SelectOption(label: 'Error', value: 1),
                          SelectOption(label: 'Warn', value: 2),
                          SelectOption(label: 'Info', value: 3),
                          SelectOption(label: 'Debug', value: 4),
                        ],
                        onChanged: (val) {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ThemedSwitch(
                  label: l10n.settingsDebugMode,
                  tooltip: l10n.settingsDebugDesc,
                  value: false,
                  onChanged: (val) {},
                ),
              ],
            ),

            // Info
            ConfigSection(
              title: l10n.appInfo,
              width: 400,
              children: [
                ThemedInfoRow(
                  label: l10n.settingsVersion,
                  value: settings.appVersion,
                ),
                ThemedInfoRow(
                  label: "Controller SDK",
                  value: settings.sdkVersion,
                ),
                ThemedInfoRow(
                  label: l10n.settingsBuildDate,
                  value: settings.buildDate,
                ),
                const Divider(height: 32, color: Colors.white10),
                ThemedInfoRow(
                  label: l10n.appDeveloper,
                  value: settings.developer,
                ),
                ThemedInfoRow(label: l10n.appContact, value: settings.contact),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
