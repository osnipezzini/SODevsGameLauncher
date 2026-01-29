import '../core/models/hardware/hardware_status.dart';
import '../core/models/hardware/hardware_settings.dart';
import '../core/models/hardware/effect_settings.dart';
import '../core/models/hardware/gpio_settings.dart';
import '../core/models/hardware/adc_settings.dart';

class HandshakeData {
  final HardwareStatus status;
  final HardwareSettings hw;
  final EffectSettings fx;
  final GpioSettings gpio;
  final AdcSettings adc;

  const HandshakeData({
    required this.status,
    required this.hw,
    required this.fx,
    required this.gpio,
    required this.adc,
  });
}

abstract class HardwareService {
  /// Initial handshake to get full device state
  Future<HandshakeData> getHandshake();

  /// Fast polling for real-time status (torque, position)
  Future<HardwareStatus> pollStatus();

  /// Reboot the device
  Future<void> reboot();

  /// Reset Center
  Future<void> resetCenter();

  /// Save current settings to EEPROM
  Future<void> saveToEeprom();

  /// Update a specific Effect setting
  Future<void> updateEffectSetting(int index, int value);

  /// Update a specific Hardware setting
  Future<void> updateHardwareSetting(int index, int value);

  /// Enter DFU mode
  Future<void> enterDfu();
}
