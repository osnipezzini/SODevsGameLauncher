import 'dart:async';
import 'package:flutter/foundation.dart';
import '../../services/hardware_service.dart';
import '../../core/models/hardware/hardware_status.dart';
import '../../core/models/hardware/hardware_settings.dart';
import '../../core/models/hardware/effect_settings.dart';
import '../../core/models/hardware/gpio_settings.dart';
import '../../core/models/hardware/adc_settings.dart';
import '../../core/models/hardware/hardware_setting_id.dart';
import '../../core/enums/device_connection_state.dart';

import 'package:logging/logging.dart';

class HardwareState extends ChangeNotifier {
  final _logger = Logger('HardwareState');
  final HardwareService _service;

  DeviceConnectionState _connectionState = DeviceConnectionState.disconnected;
  DeviceConnectionState get connectionState => _connectionState;

  HardwareStatus _status = HardwareStatus.empty();
  HardwareStatus get status => _status;

  HardwareSettings? _hw;
  HardwareSettings? get hw => _hw;

  EffectSettings? _fx;
  EffectSettings? get fx => _fx;

  GpioSettings? _gpio;
  GpioSettings? get gpio => _gpio;

  AdcSettings? _adc;
  AdcSettings? get adc => _adc;

  String? _lastError;
  String? get lastError => _lastError;

  Timer? _pollTimer;

  bool get isConnected => _connectionState == DeviceConnectionState.connected;

  HardwareState(this._service);

  Future<void> connect() async {
    if (_connectionState == DeviceConnectionState.connecting ||
        _connectionState == DeviceConnectionState.connected) {
      return;
    }

    _connectionState = DeviceConnectionState.connecting;
    notifyListeners();

    try {
      final handshake = await _service.getHandshake();
      _status = handshake.status;
      _hw = handshake.hw;
      _fx = handshake.fx;
      _gpio = handshake.gpio;
      _adc = handshake.adc;
      _connectionState = DeviceConnectionState.connected;
      _lastError = null;
      notifyListeners();

      _startPolling();
    } catch (e) {
      _connectionState = DeviceConnectionState.error;
      _lastError = e.toString();
      notifyListeners();
    }
  }

  void _startPolling() {
    _pollTimer?.cancel();
    _pollTimer = Timer.periodic(const Duration(milliseconds: 16), (
      timer,
    ) async {
      if (_connectionState != DeviceConnectionState.connected) {
        timer.cancel();
        return;
      }
      try {
        final newStatus = await _service.pollStatus();
        _status = newStatus;
        notifyListeners();
      } catch (e) {
        _logger.severe("Polling Error: $e");
        _connectionState = DeviceConnectionState.error;
        notifyListeners();
      }
    });
  }

  Future<void> updateHardwareSetting(int index, int value) async {
    await _service.updateHardwareSetting(index, value);

    final id = HardwareSettingId.fromValue(index);
    if (_hw != null && id == HardwareSettingId.forceEnabled) {
      _hw = _hw!.copyWith(forceEnabled: value);
      notifyListeners();
    }
    // We could add more optimistic updates here for other settings if needed
  }

  Future<void> reboot() async {
    await _service.reboot();
  }

  Future<void> resetCenter() async {
    await _service.resetCenter();
  }

  Future<void> saveToEeprom() async {
    await _service.saveToEeprom();
  }

  Future<void> enterDfu() async {
    await _service.enterDfu();
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    super.dispose();
  }
}
