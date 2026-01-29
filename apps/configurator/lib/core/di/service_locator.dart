import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import '../../services/log_service.dart';
import '../../services/app_log_service.dart';
import '../../services/mock_hardware_service.dart';
import '../../services/mock_license_service.dart';
import '../../shared/state/hardware_state.dart';
import '../../shared/state/settings_state.dart';
import '../../shared/state/license_state.dart';
import 'package:flutter/foundation.dart';

abstract class ServiceLocator {
  List<SingleChildWidget> get providers;
}

ServiceLocator _serviceLocator = kDebugMode
    ? _DevServiceLocator()
    : _ProdServiceLocator();
ServiceLocator get serviceLocator => _serviceLocator;

class _DevServiceLocator implements ServiceLocator {
  @override
  List<SingleChildWidget> get providers {
    final logService = AppLogService();
    final hardwareService = MockHardwareService();
    final licenseService = MockLicenseService();

    return [
      Provider<LogService>.value(value: logService),
      ChangeNotifierProvider(create: (_) => HardwareState(hardwareService)),
      ChangeNotifierProvider(create: (_) => SettingsState()),
      ChangeNotifierProvider(create: (_) => LicenseState(licenseService)),
    ];
  }
}

class _ProdServiceLocator implements ServiceLocator {
  @override
  List<SingleChildWidget> get providers {
    // For now using mocks as placeholders, but this would use real services
    final logService = AppLogService();
    final hardwareService =
        MockHardwareService(); // Replace with RealHardwareService
    final licenseService =
        MockLicenseService(); // Replace with RealLicenseService

    return [
      Provider<LogService>.value(value: logService),
      ChangeNotifierProvider(create: (_) => HardwareState(hardwareService)),
      ChangeNotifierProvider(create: (_) => SettingsState()),
      ChangeNotifierProvider(create: (_) => LicenseState(licenseService)),
    ];
  }
}
