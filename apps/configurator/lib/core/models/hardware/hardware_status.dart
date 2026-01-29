class HardwareStatus {
  final int position;
  final int torque;
  final int buttons;
  final List<int> adc;
  final String?
  firmwareVersion; // Simplified from complex object or kept as String
  final List<int>? deviceId;
  final List<int>? serialKey;
  final bool isRegistered;

  const HardwareStatus({
    required this.position,
    required this.torque,
    required this.buttons,
    required this.adc,
    this.firmwareVersion,
    this.deviceId,
    this.serialKey,
    required this.isRegistered,
  });

  // Default "Empty" status
  factory HardwareStatus.empty() {
    return const HardwareStatus(
      position: 0,
      torque: 0,
      buttons: 0,
      adc: [],
      isRegistered: false,
    );
  }
}
