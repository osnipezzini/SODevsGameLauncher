import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/settings_state.dart';

class NotificationsSettingsCard extends StatelessWidget {
  const NotificationsSettingsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final settings = context.watch<SettingsState>();

    return ConfigSection(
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
          value: settings.toastMargin,
          min: 10,
          max: 100,
          suffix: "px",
          onChanged: (val) {
            settings.setToastMargin(val);
          },
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Row(
                  children: [
                    Icon(Icons.check_circle, color: colors.bgMain, size: 20),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.testToastMessage,
                        style: const TextStyle(fontWeight: FontWeight.w600),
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
    );
  }
}
