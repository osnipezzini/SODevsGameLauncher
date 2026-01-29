import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:logging/logging.dart';
import 'app.dart';
import 'services/mock_hardware_service.dart';
import 'services/hardware_service.dart';
import 'shared/state/hardware_state.dart';

import 'shared/state/settings_state.dart';

void main() {
  Logger.root.level = Level.ALL;
  Logger.root.onRecord.listen((record) {
    // ignore: avoid_print
    print('${record.level.name}: ${record.time}: ${record.message}');
  });

  // Dependency Injection Root
  final HardwareService hardwareService = MockHardwareService();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HardwareState(hardwareService)),
        ChangeNotifierProvider(create: (_) => SettingsState()),
      ],
      child: const App(),
    ),
  );
}
