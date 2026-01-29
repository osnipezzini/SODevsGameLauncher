import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:logging/logging.dart';
import 'src/rust/frb_generated.dart';
import 'app.dart';
import 'core/di/service_locator.dart';
import 'features/monitor/ui/popout_window_app.dart';

Widget _getChild(List<String> args) {
  final isMultiWindow = args.isNotEmpty && args.first == 'multi_window';
  if (isMultiWindow) {
    return PopoutWindowApp(
      windowId: args[1],
      arguments: args[2].isEmpty
          ? const {}
          : jsonDecode(args[2]) as Map<String, dynamic>,
    );
  }
  return const App();
}

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();
  await RustLib.init();

  final isMultiWindow = args.isNotEmpty && args.first == 'multi_window';

  if (!isMultiWindow) {
    Logger.root.level = Level.ALL;
    Logger.root.onRecord.listen((record) {
      // ignore: avoid_print
      print('${record.level.name}: ${record.time}: ${record.message}');
    });
  }

  runApp(
    MultiProvider(providers: serviceLocator.providers, child: _getChild(args)),
  );
}
