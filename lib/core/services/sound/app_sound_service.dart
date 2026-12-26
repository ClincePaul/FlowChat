import 'package:flutter/foundation.dart';
import 'package:sound_library/sound_library.dart';

enum AppSound { delete, message, notification }

class AppSoundService {
  AppSoundService._();

  static bool _initialized = false;

  static Future<void> init() async {
    if (_initialized) return;

    try {
      await SoundPlayer.checkLocalStorageEnabled();
      _initialized = true;

      debugPrint('APP SOUNDS INITIALIZED');
    } catch (e) {
      debugPrint('SOUND INITIALIZATION ERROR: $e');
    }
  }

  static Future<void> play(AppSound sound) async {
    final Sounds selectedSound = switch (sound) {
      AppSound.delete => Sounds.mention, //its a package
      AppSound.message => Sounds.action,
      AppSound.notification => Sounds.notification,
    };

    try {
      await SoundPlayer.play(selectedSound, volume: 0.35);

      debugPrint('SOUND PLAYING: $sound');
    } catch (e) {
      debugPrint('SOUND PLAY ERROR: $sound - $e');
    }
  }

  static void setEnabled(bool enabled) {
    SoundPlayer.setAudioEnabled(enabled);
  }
}
