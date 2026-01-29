import 'firmware_version.dart';

class HardwareStatus {
  final int position;
  final int torque;
  final int buttons;
  final List<int> adc;
  final FirmwareVersion firmwareVersion;
  final List<int>? deviceId;
  final List<int>? serialKey;
  final bool isRegistered;

  const HardwareStatus({
    required this.position,
    required this.torque,
    required this.buttons,
    required this.adc,
    required this.firmwareVersion,
    this.deviceId,
    this.serialKey,
    required this.isRegistered,
  });

  // Default "Empty" status
  factory HardwareStatus.empty() {
    return HardwareStatus(
      position: 0,
      torque: 0,
      buttons: 0,
      adc: [],
      firmwareVersion: FirmwareVersion.empty(),
      isRegistered: false,
    );
  }
}
