import 'package:vibration/vibration.dart';

class HapticUtils {
  HapticUtils._();

  static Future<void> error() async {
    if (await Vibration.hasVibrator()) {
      await Vibration.vibrate(
        duration: 100,
        amplitude: 255,
      );
    }
  }

  static Future<void> tap() async {
    if (await Vibration.hasVibrator()) {
      await Vibration.vibrate(
        duration: 30,
        amplitude: 100,
      );
    }
  }

    static Future<void> longPress() async {
    if (await Vibration.hasVibrator()) {
      await Vibration.vibrate(
        duration: 35,
        amplitude: 100,
      );
    }
  }


  static Future<void> light() async {
    if (await Vibration.hasVibrator()) {
      await Vibration.vibrate(
        duration: 50,
        amplitude: 100,
      );
    }
  }

  static Future<void> medium() async {
    if (await Vibration.hasVibrator()) {
      await Vibration.vibrate(
        duration: 70,
        amplitude: 180,
      );
    }
  }

  static Future<void> heavy() async {
    if (await Vibration.hasVibrator()) {
      await Vibration.vibrate(
        duration: 120,
        amplitude: 255,
      );
    }
  }
}