import 'dart:io';

class AudioCodecUtils {
  const AudioCodecUtils._();

  static List<String> arguments(String inputPath) {
    final extension = _extension(inputPath);

    switch (extension) {
      case '.mp3':
        return [
          '-c:a',
          'libmp3lame',
          '-q:a',
          '2',
        ];

      case '.m4a':
      case '.mp4':
      case '.aac':
        return [
          '-c:a',
          'aac',
          '-b:a',
          '192k',
        ];

      case '.ogg':
        return [
          '-c:a',
          'libvorbis',
          '-q:a',
          '5',
        ];

      case '.opus':
        return [
          '-c:a',
          'libopus',
          '-b:a',
          '128k',
        ];

      case '.wav':
        return [
          '-c:a',
          'pcm_s16le',
        ];

      case '.flac':
        return [
          '-c:a',
          'flac',
        ];

      default:
        return [
          '-c:a',
          'aac',
          '-b:a',
          '192k',
        ];
    }
  }

  static String _extension(String path) {
    final fileName = File(path).uri.pathSegments.last;
    final dotIndex = fileName.lastIndexOf('.');

    if (dotIndex == -1) {
      return '.m4a';
    }

    return fileName.substring(dotIndex).toLowerCase();
  }
}