import 'package:flutter/services.dart';

class ScreenshotProtection {
  ScreenshotProtection._();

  static const MethodChannel _channel =
      MethodChannel('flowchat/screenshot_protection');

  static Future<void> enable() async {
    await _channel.invokeMethod('enable');
  }

  static Future<void> disable() async {
    await _channel.invokeMethod('disable');
  }
}