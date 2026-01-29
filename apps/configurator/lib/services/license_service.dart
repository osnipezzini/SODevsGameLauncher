abstract class LicenseService {
  Future<bool> activateLicense(String serialKey);
  Future<bool> validateLicense();
}
