import '../src/rust/api/simple.dart';
import 'license_service.dart';

class RealLicenseService implements LicenseService {
  final NativeHardwareService _native = NativeHardwareService();

  @override
  Future<bool> activateLicense(String serialKey) async {
    try {
      // Split serialKey "XXXX-XXXX-XXXX" or "XXXXXXXX XXXXXXXX XXXXXXXX"
      // Supporting space or dash as separator
      final separator = serialKey.contains('-') ? '-' : ' ';
      final parts = serialKey.trim().split(separator);

      if (parts.length != 3) {
        // Fallback: maybe it's 24 chars raw hex
        if (serialKey.length == 24) {
          final key = <int>[];
          key.add(int.parse(serialKey.substring(0, 8), radix: 16));
          key.add(int.parse(serialKey.substring(8, 16), radix: 16));
          key.add(int.parse(serialKey.substring(16, 24), radix: 16));
          await _native.activateLicense(key: key);
          return true;
        }
        return false;
      }

      final key = parts.map((p) => int.parse(p, radix: 16)).toList();
      await _native.activateLicense(key: key);
      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> validateLicense() async {
    try {
      final status = await _native.pollStatus();
      return status.isRegistered;
    } catch (e) {
      return false;
    }
  }
}
