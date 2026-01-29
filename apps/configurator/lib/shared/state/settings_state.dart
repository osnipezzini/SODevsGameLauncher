import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:logging/logging.dart';

class SettingsState extends ChangeNotifier {
  Locale _locale = const Locale('en');
  String _accentColor = '#00D4FF';
  String _fontFamily = 'Outfit';
  double _fontSize = 14.0;
  String _toastPosition = 'top-right';
  double _toastMargin = 24.0;

  Level _minLogLevel = Level.INFO;
  bool _debugMode = false;

  String _appVersion = "v1.0.0";
  String _buildNumber = "1";

  SettingsState() {
    _initPackageInfo();
  }

  Future<void> _initPackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      _appVersion = info.version;
      _buildNumber = info.buildNumber;
      notifyListeners();
    } catch (_) {
      // Fallback
    }
  }

  String get appVersion => "v$_appVersion+$_buildNumber";
  String get sdkVersion => "v0.9.8";
  String get buildDate => "2026-01-28";
  String get developer => "Osni Pezzini Junior";
  String get contact => "osnipezzini@gmail.com";

  Locale get locale => _locale;
  String get accentColor => _accentColor;
  String get fontFamily => _fontFamily;
  double get fontSize => _fontSize;
  String get toastPosition => _toastPosition;
  double get toastMargin => _toastMargin;
  Level get minLogLevel => _minLogLevel;
  bool get debugMode => _debugMode;

  void setLocale(String languageCode) {
    _locale = Locale(languageCode);
    notifyListeners();
  }

  void setAccentColor(String colorHex) {
    _accentColor = colorHex;
    notifyListeners();
  }

  void setFontFamily(String family) {
    _fontFamily = family;
    notifyListeners();
  }

  void setFontSize(double size) {
    _fontSize = size;
    notifyListeners();
  }

  void setToastPosition(String position) {
    _toastPosition = position;
    notifyListeners();
  }

  void setToastMargin(double margin) {
    _toastMargin = margin;
    notifyListeners();
  }

  void setMinLogLevel(Level level) {
    _minLogLevel = level;
    Logger.root.level = level;
    notifyListeners();
  }

  void setDebugMode(bool enabled) {
    _debugMode = enabled;
    notifyListeners();
  }
}
