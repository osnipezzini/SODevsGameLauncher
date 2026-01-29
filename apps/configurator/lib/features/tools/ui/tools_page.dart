import 'package:flutter/material.dart';
import 'widgets/ffb_diagnostics_card.dart';
import 'widgets/maintenance_card.dart';
import 'widgets/mapping_service_card.dart';

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});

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
            FfbDiagnosticsCard(),
            MaintenanceCard(),
            MappingServiceCard(),
          ],
        ),
      ),
    );
  }
}
