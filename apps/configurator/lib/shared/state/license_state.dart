import 'package:flutter/material.dart';
import '../../services/license_service.dart';

class LicenseState extends ChangeNotifier {
  final LicenseService _service;

  bool _isActivated = false;
  bool get isActivated => _isActivated;

  String _serialKey = "0000000000000000";
  String get serialKey => _serialKey;

  StateStatus _status = StateStatus.idle;
  StateStatus get status => _status;

  LicenseState(this._service);

  void setSerialKey(String key) {
    _serialKey = key;
    notifyListeners();
  }

  Future<void> activate() async {
    _status = StateStatus.loading;
    notifyListeners();

    try {
      final success = await _service.activateLicense(_serialKey);
      if (success) {
        _isActivated = true;
        _status = StateStatus.success;
      } else {
        _status = StateStatus.error;
      }
    } catch (_) {
      _status = StateStatus.error;
    }
    notifyListeners();
  }
}

enum StateStatus { idle, loading, success, error }
