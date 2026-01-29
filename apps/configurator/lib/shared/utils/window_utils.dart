import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';
import 'window_method.dart';

class WindowUtils {
  static const _channel = MethodChannel('com.sodevs.ffbeast/window_utils');

  static Future<void> setAlwaysOnTop(bool alwaysOnTop) async {
    if (kIsWeb) return;
    if (Platform.isLinux || Platform.isWindows || Platform.isMacOS) {
      try {
        await _channel.invokeMethod(
          WindowMethod.setAlwaysOnTop.method,
          alwaysOnTop,
        );
      } on PlatformException catch (e) {
        // ignore: avoid_print
        print('Error setting always on top: $e');
      }
    }
  }

  static Future<void> setTitle(String title) async {
    if (kIsWeb) return;
    if (Platform.isLinux || Platform.isWindows || Platform.isMacOS) {
      try {
        await _channel.invokeMethod(WindowMethod.setTitle.method, title);
      } on PlatformException catch (e) {
        // ignore: avoid_print
        print('Error setting title: $e');
      }
    }
  }

  static Future<void> closeWindow() async {
    if (kIsWeb) return;
    if (Platform.isLinux || Platform.isWindows || Platform.isMacOS) {
      try {
        await _channel.invokeMethod(WindowMethod.close.method);
      } on PlatformException catch (e) {
        // ignore: avoid_print
        print('Error closing window: $e');
      }
    }
  }
}
