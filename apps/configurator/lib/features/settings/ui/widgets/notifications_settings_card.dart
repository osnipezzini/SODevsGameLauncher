import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_frontend/shared_frontend.dart';
import 'package:configurator/l10n/app_localizations.dart';
import 'package:configurator/shared/state/settings_state.dart';
import 'package:configurator/services/toast_service.dart';

class NotificationsSettingsCard extends StatelessWidget {
  final double? width;
  const NotificationsSettingsCard({super.key, this.width});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.colors;
    final settings = context.watch<SettingsState>();

    return ConfigSection(
      title: l10n.settingsNotifications,
      width: width,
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
            context.read<ToastService>().showToast(
              context,
              l10n.testToastMessage,
              icon: Icons.check_circle,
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
