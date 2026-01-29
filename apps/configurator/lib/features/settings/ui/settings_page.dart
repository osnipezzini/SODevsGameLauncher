import 'package:flutter/material.dart';
import 'widgets/ui_settings_card.dart';
import 'widgets/notifications_settings_card.dart';
import 'widgets/advanced_settings_card.dart';
import 'widgets/app_info_card.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(24),
        child: Wrap(
          spacing: 24,
          runSpacing: 24,
          children: [
            UiSettingsCard(),
            NotificationsSettingsCard(),
            AdvancedSettingsCard(),
            AppInfoCard(),
          ],
        ),
      ),
    );
  }
}
