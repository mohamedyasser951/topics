import 'package:flutter/services.dart';

class ScreenSecurity {
  static const _channel = MethodChannel('screen_security');

  static Future<void> enable() async {
    try {
      await _channel.invokeMethod('enableSecureScreen');
    } on PlatformException catch (e) {
      print("Secure screen enable failed: ${e.message}");
    }
  }

  static Future<void> disable() async {
    try {
      await _channel.invokeMethod('disableSecureScreen');
    } on PlatformException catch (e) {
      print("Secure screen disable failed: ${e.message}");
    }
  }
}
