import 'license_service.dart';
import 'package:logging/logging.dart';

class MockLicenseService implements LicenseService {
  final _logger = Logger('MockLicenseService');

  @override
  Future<bool> activateLicense(String serialKey) async {
    _logger.info('MOCK: Activating license with key: $serialKey');
    await Future.delayed(const Duration(seconds: 1));
    return true;
  }

  @override
  Future<bool> validateLicense() async {
    return false;
  }
}
