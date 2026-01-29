import 'package:flutter/material.dart';
import 'package:configurator/shared/widgets/masonry_layout.dart';
import 'widgets/ffb_diagnostics_card.dart';
import 'widgets/maintenance_card.dart';
import 'widgets/mapping_service_card.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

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
                const FfbDiagnosticsCard(),
                const MaintenanceCard(),
                const MappingServiceCard(),
              ],
            ),
          );
        },
      ),
    );
  }
}
