import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/settings_state.dart';

class UiSettingsCard extends StatelessWidget {
  final double? width;
  const UiSettingsCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final fonts = context.fonts;
    final settings = context.watch<SettingsState>();

    return ConfigSection(
      title: l10n.settingsUI,
      width: width,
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
          value: settings.fontFamily,
          options: const [
            SelectOption(label: 'Outfit', value: 'Outfit'),
            SelectOption(label: 'JetBrains Mono', value: 'JetBrains Mono'),
            SelectOption(label: 'System Default', value: 'system-ui'),
          ],
          onChanged: (val) {
            settings.setFontFamily(val);
          },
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
          mainAxisSize: MainAxisSize.min,
          children: ['#00D4FF', '#E056FD', '#0088FF', '#00CCAA', '#FFFF6B9D']
              .map((hex) {
                final color = Color(int.parse(hex.replaceFirst('#', '0xFF')));
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ThemedColorDot(
                    color: color,
                    isSelected: settings.accentColor == hex,
                    onTap: () => settings.setAccentColor(hex),
                  ),
                );
              })
              .toList(),
        ),
      ],
    );
  }
}
