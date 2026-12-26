import 'dart:io';
import 'package:share_plus/share_plus.dart';

class ShareUtils {
  ShareUtils._();

  static Future<void> shareImage(File imageFile) async {
    await SharePlus.instance.share(ShareParams(files: [XFile(imageFile.path)]));
  }

  static Future<void> shareText(String text) async {
    await SharePlus.instance.share(ShareParams(text: text));
  }

  static Future<void> shareAudio(File audioFile) async {
    await SharePlus.instance.share(ShareParams(files: [XFile(audioFile.path)]));
  }
}
