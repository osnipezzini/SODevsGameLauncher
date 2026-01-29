import 'package:flutter/material.dart';
import 'widgets/ui_settings_card.dart';
import 'widgets/notifications_settings_card.dart';
import 'widgets/advanced_settings_card.dart';
import 'widgets/app_info_card.dart';
import 'package:configurator/shared/widgets/masonry_layout.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: LayoutBuilder(
        builder: (context, constraints) {
          const double padding = 24.0;
          const double spacing = 24.0;
          const double minCardWidth = 400.0;

          final double availableWidth = constraints.maxWidth - (padding * 2);

          int columns = (availableWidth / minCardWidth).floor();
          if (columns < 1) columns = 1;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(padding),
            child: MasonryLayout(
              columns: columns,
              spacing: spacing,
              children: [
                const UiSettingsCard(),
                const NotificationsSettingsCard(),
                const AdvancedSettingsCard(),
                const AppInfoCard(),
              ],
            ),
          );
        },
      ),
    );
  }
}
