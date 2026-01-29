import 'dart:async';
import 'dart:math';
import '../services/hardware_service.dart';
import '../core/models/hardware/hardware_status.dart';
import '../core/models/hardware/hardware_settings.dart';
import '../core/models/hardware/effect_settings.dart';
import '../core/models/hardware/gpio_settings.dart';
import '../core/models/hardware/adc_settings.dart';
import '../core/models/hardware/firmware_version.dart';

import 'package:logging/logging.dart';

class MockHardwareService implements HardwareService {
  final _logger = Logger('MockHardwareService');
  Timer? _simTimer;
  double _simTime = 0;

  // Internal mocked state
  HardwareStatus _currentStatus = HardwareStatus.empty();

  final HardwareSettings _mockHw = const HardwareSettings(
    encoderCpr: 16384,
    powerLimit: 50,
    brakingLimit: 10,
    amplifierGain: 1,
    polePairs: 11,
    calibrationSpeed: 5,
    calibrationMagnitude: 10,
    forceEnabled: 1,
    encoderDirection: 1,
    forceDirection: 1,
    debugTorque: 0,
    proportionalGain: 100,
    integralGain: 10,
    positionSmoothing: 5,
    speedBufferSize: 10,
  );

  final EffectSettings _mockFx = const EffectSettings(
    motionRange: 900,
    totalEffectStrength: 100,
    integratedSpringStrength: 20,
    staticDampeningStrength: 10,
    dynamicDampeningStrength: 5,
    softStopStrength: 80,
    softStopRange: 10,
    softStopDampeningStrength: 50,
    directXConstantStrength: 100,
    directXPeriodicStrength: 100,
    directXSpringStrength: 100,
    directXConstantDirection: 0,
  );

  final GpioSettings _mockGpio = const GpioSettings(
    pinMode: [0, 0, 0, 0, 0, 0],
    buttonMode: [0, 0],
    extensionMode: 0,
    spiMode: 0,
    spiLatchMode: 0,
    spiLatchDelay: 10,
    spiClkPulseLength: 5,
  );

  final AdcSettings _mockAdc = const AdcSettings(
    raxisMin: [0, 0, 0, 0, 0, 0],
    raxisMax: [4095, 4095, 4095, 4095, 4095, 4095],
    raxisSmoothing: [0, 0, 0, 0, 0, 0],
    raxisToButtonLow: [0, 0, 0, 0, 0, 0],
    raxisToButtonHigh: [0, 0, 0, 0, 0, 0],
    raxisInvert: [0, 0, 0, 0, 0, 0],
  );

  MockHardwareService() {
    // Start a simulation loop to generate fake torque data
    _simTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      _simTime += 0.05;
      // Simulate a sine wave torque
      final torque = (sin(_simTime) * 5000).toInt();
      _currentStatus = HardwareStatus(
        position: (sin(_simTime * 0.5) * 1000).toInt(),
        torque: torque,
        buttons: 0,
        adc: [100, 200, 300],
        isRegistered: true,
        firmwareVersion: const FirmwareVersion(
          releaseType: 1,
          major: 0,
          minor: 0,
          patch: 0,
        ),
      );
    });
  }

  void dispose() {
    _simTimer?.cancel();
  }

  @override
  Future<HandshakeData> getHandshake() async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate latency
    return HandshakeData(
      status: _currentStatus,
      hw: _mockHw,
      fx: _mockFx,
      gpio: _mockGpio,
      adc: _mockAdc,
    );
  }

  @override
  Future<HardwareStatus> pollStatus() async {
    // Minimal delay for polling
    await Future.delayed(const Duration(milliseconds: 2));
    return _currentStatus;
  }

  @override
  Future<void> reboot() async {
    _logger.info("MOCK: Device rebooting...");
    await Future.delayed(const Duration(seconds: 2));
  }

  @override
  Future<void> resetCenter() async {
    _logger.info("MOCK: Center reset.");
  }

  @override
  Future<void> saveToEeprom() async {
    _logger.info("MOCK: Settings saved to EEPROM.");
    await Future.delayed(const Duration(milliseconds: 500));
  }

  @override
  Future<void> updateEffectSetting(int index, int value) async {
    _logger.info("MOCK: Updated Effect $index to $value");
  }

  @override
  Future<void> updateHardwareSetting(int index, int value) async {
    _logger.info("MOCK: Updated HW $index to $value");
  }

  @override
  Future<void> enterDfu() async {
    _logger.info("MOCK: Entering DFU mode...");
    await Future.delayed(const Duration(seconds: 1));
  }
}
