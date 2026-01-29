import 'package:logging/logging.dart';
import 'dart:typed_data';
import '../core/models/hardware/hardware_status.dart';
import '../core/models/hardware/hardware_settings.dart';
import '../core/models/hardware/effect_settings.dart';
import '../core/models/hardware/gpio_settings.dart';
import '../core/models/hardware/adc_settings.dart';
import '../core/models/hardware/firmware_version.dart';
import 'hardware_service.dart';
import '../src/rust/api/simple.dart';
import '../src/rust/api/dto/native_wheel_status.dart';
import '../core/models/hardware/hardware_setting_id.dart';

class RealHardwareService implements HardwareService {
  final _logger = Logger('RealHardwareService');
  final NativeHardwareService _native = NativeHardwareService();

  @override
  Future<HandshakeData> getHandshake() async {
    try {
      await connect();
      final handshake = await _native.getHandshake();

      return HandshakeData(
        status: _mapStatus(handshake.status),
        hw: HardwareSettings(
          encoderCpr: handshake.hw.encoderCpr,
          powerLimit: handshake.hw.powerLimit,
          brakingLimit: handshake.hw.brakingLimit,
          amplifierGain: handshake.hw.amplifierGain,
          polePairs: handshake.hw.polePairs,
          calibrationSpeed: handshake.hw.calibrationSpeed,
          calibrationMagnitude: handshake.hw.calibrationMagnitude,
          forceEnabled: handshake.hw.forceEnabled ? 1 : 0,
          encoderDirection: handshake.hw.encoderDirection,
          forceDirection: handshake.hw.forceDirection,
          debugTorque: handshake.hw.debugTorque,
          proportionalGain: handshake.hw.proportionalGain,
          integralGain: handshake.hw.integralGain,
          positionSmoothing: handshake.hw.positionSmoothing,
          speedBufferSize: handshake.hw.speedBufferSize,
        ),
        fx: EffectSettings(
          motionRange: handshake.fx.motionRange,
          totalEffectStrength: handshake.fx.totalEffectStrength,
          integratedSpringStrength: handshake.fx.integratedSpringStrength,
          staticDampeningStrength: handshake.fx.staticDampeningStrength,
          dynamicDampeningStrength: handshake.fx.dynamicDampeningStrength,
          softStopStrength: handshake.fx.softStopStrength,
          softStopRange: handshake.fx.softStopRange,
          softStopDampeningStrength: handshake.fx.softStopDampeningStrength,
          directXConstantStrength: handshake.fx.directXConstantStrength,
          directXPeriodicStrength: handshake.fx.directXPeriodicStrength,
          directXSpringStrength: handshake.fx.directXSpringStrength,
          directXConstantDirection: handshake.fx.directXConstantDirection,
        ),
        gpio: GpioSettings(
          pinMode: handshake.gpio.pinMode.toList(),
          buttonMode: handshake.gpio.buttonMode.toList(),
          extensionMode: handshake.gpio.extensionMode,
          spiMode: handshake.gpio.spiMode,
          spiLatchMode: handshake.gpio.spiLatchMode,
          spiLatchDelay: handshake.gpio.spiLatchDelay,
          spiClkPulseLength: handshake.gpio.spiClkPulseLength,
        ),
        adc: AdcSettings(
          raxisMin: handshake.adc.raxisMin.toList(),
          raxisMax: handshake.adc.raxisMax.toList(),
          raxisSmoothing: handshake.adc.raxisSmoothing.toList(),
          raxisToButtonLow: handshake.adc.raxisToButtonLow.toList(),
          raxisToButtonHigh: handshake.adc.raxisToButtonHigh.toList(),
          raxisInvert: handshake.adc.raxisInvert.map((x) => x ? 1 : 0).toList(),
        ),
      );
    } catch (e) {
      _logger.severe("Handshake failed: $e");
      return HandshakeData(
        status: HardwareStatus.empty(),
        hw: const HardwareSettings(
          encoderCpr: 0,
          powerLimit: 0,
          brakingLimit: 0,
          amplifierGain: 0,
          polePairs: 0,
          calibrationSpeed: 0,
          calibrationMagnitude: 0,
          forceEnabled: 0,
          encoderDirection: 0,
          forceDirection: 0,
          debugTorque: 0,
          proportionalGain: 0,
          integralGain: 0,
          positionSmoothing: 0,
          speedBufferSize: 0,
        ),
        fx: const EffectSettings(
          motionRange: 900,
          totalEffectStrength: 100,
          integratedSpringStrength: 0,
          staticDampeningStrength: 0,
          dynamicDampeningStrength: 0,
          softStopStrength: 0,
          softStopRange: 0,
          softStopDampeningStrength: 0,
          directXConstantStrength: 0,
          directXPeriodicStrength: 0,
          directXSpringStrength: 0,
          directXConstantDirection: 0,
        ),
        gpio: const GpioSettings(
          pinMode: [],
          buttonMode: [],
          extensionMode: 0,
          spiMode: 0,
          spiLatchMode: 0,
          spiLatchDelay: 0,
          spiClkPulseLength: 0,
        ),
        adc: const AdcSettings(
          raxisMin: [],
          raxisMax: [],
          raxisSmoothing: [],
          raxisToButtonLow: [],
          raxisToButtonHigh: [],
          raxisInvert: [],
        ),
      );
    }
  }

  Future<void> connect() async {
    try {
      if (!await _native.isConnected()) {
        await _native.connect();
        _logger.info("Connected to hardware via Rust.");
      }
    } catch (e) {
      _logger.severe("Failed to connect: $e");
      rethrow;
    }
  }

  @override
  Future<HardwareStatus> pollStatus() async {
    try {
      final nativeStatus = await _native.pollStatus();
      return _mapStatus(nativeStatus);
    } catch (e) {
      _logger.finest("Poll failed: $e");
      return HardwareStatus.empty();
    }
  }

  HardwareStatus _mapStatus(NativeWheelStatus n) {
    return HardwareStatus(
      position: n.position,
      torque: n.torque,
      buttons: n.buttons,
      adc: n.adc.toList(),
      firmwareVersion: FirmwareVersion(
        releaseType: n.firmware.releaseType,
        major: n.firmware.major,
        minor: n.firmware.minor,
        patch: n.firmware.patch,
      ),
      isRegistered: n.isRegistered,
      deviceId: n.deviceId?.toList(),
      serialKey: n.serialKey?.toList(),
    );
  }

  @override
  Future<void> reboot() async {
    await _native.rebootDevice();
  }

  @override
  Future<void> enterDfu() async {
    await _native.enterDfu();
  }

  @override
  Future<void> resetCenter() async {
    await _native.resetCenter();
  }

  @override
  Future<void> saveToEeprom() async {
    await _native.saveSettings();
  }

  @override
  Future<void> updateEffectSetting(int index, int value) async {
    await _updateSetting(index, value);
  }

  @override
  Future<void> updateHardwareSetting(int index, int value) async {
    await _updateSetting(index, value);
  }

  Future<void> _updateSetting(int id, int value) async {
    try {
      final setting = HardwareSettingId.fromValue(id);
      final is16Bit = setting?.is16Bit ?? false;
      final data = Uint8List(is16Bit ? 2 : 1);
      final byteData = ByteData.view(data.buffer);

      if (is16Bit) {
        byteData.setUint16(0, value, Endian.little);
      } else {
        byteData.setUint8(0, value);
      }

      await _native.updateHardwareSetting(id: id, index: 0, data: data);
      _logger.info("Updated setting ${setting?.name ?? id} to $value");
    } catch (e) {
      _logger.severe("Failed to update setting $id: $e");
    }
  }
}
