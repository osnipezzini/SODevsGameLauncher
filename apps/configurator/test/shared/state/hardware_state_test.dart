import 'package:configurator/core/enums/device_connection_state.dart';
import 'package:configurator/core/models/hardware/adc_settings.dart';
import 'package:configurator/core/models/hardware/effect_settings.dart';
import 'package:configurator/core/models/hardware/gpio_settings.dart';
import 'package:configurator/core/models/hardware/hardware_settings.dart';
import 'package:configurator/core/models/hardware/hardware_status.dart';
import 'package:configurator/core/models/hardware/firmware_version.dart';
import 'package:configurator/services/hardware_service.dart';
import 'package:configurator/shared/state/hardware_state.dart';
import 'package:flutter_test/flutter_test.dart';

class MockServiceForTest implements HardwareService {
  final HandshakeData? handshakeData;
  final HardwareStatus? pollData;
  final Exception? error;

  MockServiceForTest({this.handshakeData, this.pollData, this.error});

  @override
  Future<HandshakeData> getHandshake() async {
    if (error != null) throw error!;
    return handshakeData ?? _defaultHandshake();
  }

  @override
  Future<HardwareStatus> pollStatus() async {
    if (error != null) throw error!;
    return pollData ?? HardwareStatus.empty();
  }

  @override
  Future<void> reboot() async {}

  @override
  Future<void> resetCenter() async {}

  @override
  Future<void> saveToEeprom() async {}

  @override
  Future<void> updateEffectSetting(int index, int value) async {}

  @override
  Future<void> updateHardwareSetting(int index, int value) async {}

  @override
  Future<void> enterDfu() async {}

  HandshakeData _defaultHandshake() {
    return const HandshakeData(
      status: HardwareStatus(
        position: 100,
        torque: 50,
        buttons: 0,
        adc: [],
        isRegistered: true,
        firmwareVersion: FirmwareVersion(
          releaseType: 1,
          major: 0,
          minor: 0,
          patch: 0,
        ),
      ),
      hw: HardwareSettings(
        encoderCpr: 10,
        powerLimit: 10,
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
      fx: EffectSettings(
        motionRange: 0,
        totalEffectStrength: 0,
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
      gpio: GpioSettings(
        pinMode: [],
        buttonMode: [],
        extensionMode: 0,
        spiMode: 0,
        spiLatchMode: 0,
        spiLatchDelay: 0,
        spiClkPulseLength: 0,
      ),
      adc: AdcSettings(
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

void main() {
  group('HardwareState Tests', () {
    test('Initial state is disconnected', () {
      final service = MockServiceForTest();
      final state = HardwareState(service);
      expect(state.connectionState, DeviceConnectionState.disconnected);
    });

    test('Connect success updates state and data', () async {
      final service = MockServiceForTest();
      final state = HardwareState(service);

      await state.connect();

      expect(state.connectionState, DeviceConnectionState.connected);
      expect(state.status.position, 100);
      expect(state.status.isRegistered, true);
      expect(state.lastError, isNull);
    });

    test('Connect failure updates error state', () async {
      final service = MockServiceForTest(error: Exception('Connection Failed'));
      final state = HardwareState(service);

      await state.connect();

      expect(state.connectionState, DeviceConnectionState.error);
      expect(state.lastError, contains('Connection Failed'));
    });
  });
}
