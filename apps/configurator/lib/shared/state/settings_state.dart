import 'dart:io';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
    _loadSettings();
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

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();

    // Locale Logic
    final savedLang = prefs.getString('languageCode');
    if (savedLang != null) {
      _locale = Locale(savedLang);
    } else {
      // Detect system locale
      try {
        final String systemLocale = Platform.localeName.split('_')[0];
        if (['es', 'pt'].contains(systemLocale)) {
          _locale = Locale(systemLocale);
        } else {
          _locale = const Locale('en');
        }
      } catch (e) {
        _locale = const Locale('en');
      }
    }

    _accentColor = prefs.getString('accentColor') ?? '#00D4FF';
    _fontFamily = prefs.getString('fontFamily') ?? 'Outfit';
    _fontSize = prefs.getDouble('fontSize') ?? 14.0;
    _toastPosition = prefs.getString('toastPosition') ?? 'top-right';
    _toastMargin = prefs.getDouble('toastMargin') ?? 24.0;

    final logLevelVal = prefs.getInt('minLogLevel') ?? Level.INFO.value;
    _minLogLevel = Level.LEVELS.firstWhere(
      (l) => l.value == logLevelVal,
      orElse: () => Level.INFO,
    );
    Logger.root.level = _minLogLevel;

    _debugMode = prefs.getBool('debugMode') ?? false;

    notifyListeners();
  }

  Future<void> _saveSetting(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is String) {
      await prefs.setString(key, value);
    } else if (value is double) {
      await prefs.setDouble(key, value);
    } else if (value is int) {
      await prefs.setInt(key, value);
    } else if (value is bool) {
      await prefs.setBool(key, value);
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
    _saveSetting('languageCode', languageCode);
    notifyListeners();
  }

  void setAccentColor(String colorHex) {
    _accentColor = colorHex;
    _saveSetting('accentColor', colorHex);
    notifyListeners();
  }

  void setFontFamily(String family) {
    _fontFamily = family;
    _saveSetting('fontFamily', family);
    notifyListeners();
  }

  void setFontSize(double size) {
    _fontSize = size;
    _saveSetting('fontSize', size);
    notifyListeners();
  }

  void setToastPosition(String position) {
    _toastPosition = position;
    _saveSetting('toastPosition', position);
    notifyListeners();
  }

  void setToastMargin(double margin) {
    _toastMargin = margin;
    _saveSetting('toastMargin', margin);
    notifyListeners();
  }

  void setMinLogLevel(Level level) {
    _minLogLevel = level;
    Logger.root.level = level;
    _saveSetting('minLogLevel', level.value);
    notifyListeners();
  }

  void setDebugMode(bool enabled) {
    _debugMode = enabled;
    _saveSetting('debugMode', enabled);
    notifyListeners();
  }
}
