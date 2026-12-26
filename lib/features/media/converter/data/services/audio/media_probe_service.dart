import 'package:ffmpeg_kit_flutter_new_audio/ffprobe_kit.dart';

class MediaProbeService {
  const MediaProbeService();

  Future<Duration?> getDuration(String path) async {
    try {
      final session = await FFprobeKit.getMediaInformation(path);
      final info =  session.getMediaInformation();
      final seconds = double.tryParse(info?.getDuration() ?? '');
      if (seconds == null || seconds <= 0) return null;
      return Duration(milliseconds: (seconds * 1000).round());
    } catch (_) {
      return null;
    }
  }
}