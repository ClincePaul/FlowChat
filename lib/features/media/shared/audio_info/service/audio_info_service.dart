import 'dart:io';
import 'dart:math' as math;
import 'package:ffmpeg_kit_flutter_new_audio/ffprobe_kit.dart';
import 'package:flowchat/features/media/shared/audio_info/model/audio_info_state.dart';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

class AudioInfoService {
  final File audioFile;

  AudioInfoService(this.audioFile);

  String getFileName() {
    return audioFile.path.split(Platform.pathSeparator).last;
  }

  String getFileExtension() {
    final fileName = getFileName();
    final dotIndex = fileName.lastIndexOf('.');

    if (dotIndex == -1 || dotIndex == fileName.length - 1) {
      return 'Unknown';
    }

    return fileName.substring(dotIndex + 1).toUpperCase();
  }

  Future<int> getFileSize() async {
    try {
      return await audioFile.length();
    } catch (e) {
      debugPrint('Failed to get audio file size: $e');
      return 0;
    }
  }

  Future<DateTime?> getModifiedDate() async {
    try {
      return await audioFile.lastModified();
    } catch (e) {
      debugPrint('Failed to get modified date: $e');
      return null;
    }
  }

  Future<DateTime?> getLastAccessedDate() async {
    try {
      return await audioFile.lastAccessed();
    } catch (e) {
      debugPrint('Failed to get last accessed date: $e');
      return null;
    }
  }

  Future<Duration?> getDuration() async {
    final player = AudioPlayer();

    try {
      return await player.setFilePath(audioFile.path);
    } catch (e) {
      debugPrint('Failed to get audio duration: $e');
      return null;
    } finally {
      await player.dispose();
    }
  }

  String formatDuration(Duration? duration) {
    if (duration == null) {
      return '-';
    }

    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    String twoDigits(int value) {
      return value.toString().padLeft(2, '0');
    }

    if (hours > 0) {
      return '$hours:${twoDigits(minutes)}:${twoDigits(seconds)}';
    }

    return '${twoDigits(minutes)}:${twoDigits(seconds)}';
  }

  String formatDate(DateTime? date) {
    if (date == null) {
      return '-';
    }

    final local = date.toLocal();

    String twoDigits(int value) {
      return value.toString().padLeft(2, '0');
    }

    return '${local.year}-'
        '${twoDigits(local.month)}-'
        '${twoDigits(local.day)} '
        '${twoDigits(local.hour)}:'
        '${twoDigits(local.minute)}';
  }

  String formatBytes(int bytes) {
    if (bytes <= 0) {
      return '0 B';
    }

    const units = ['B', 'KB', 'MB', 'GB', 'TB'];
    final index = (math.log(bytes) / math.log(1024)).floor();
    final unitIndex = index.clamp(0, units.length - 1);
    final size = bytes / math.pow(1024, unitIndex);

    if (unitIndex == 0) {
      return '$bytes ${units[unitIndex]}';
    }

    return '${size.toStringAsFixed(2)} ${units[unitIndex]}';
  }

  String getAudioType() {
    final extension = getFileExtension().toLowerCase();

    switch (extension) {
      case 'mp3':
        return 'MP3';
      case 'wav':
        return 'WAV';
      case 'm4a':
        return 'M4A';
      case 'aac':
        return 'AAC';
      case 'ogg':
        return 'OGG';
      case 'opus':
        return 'Opus';
      case 'flac':
        return 'FLAC';
      case 'amr':
        return 'AMR';
      case 'aiff':
      case 'aif':
        return 'AIFF';
      case 'wma':
        return 'WMA';
      default:
        return extension.isEmpty ? 'Unknown' : extension.toUpperCase();
    }
  }

  String getMimeType() {
    final extension = getFileExtension().toLowerCase();

    switch (extension) {
      case 'mp3':
        return 'audio/mpeg';
      case 'wav':
        return 'audio/wav';
      case 'm4a':
        return 'audio/mp4';
      case 'aac':
        return 'audio/aac';
      case 'ogg':
        return 'audio/ogg';
      case 'opus':
        return 'audio/opus';
      case 'flac':
        return 'audio/flac';
      case 'amr':
        return 'audio/amr';
      case 'aiff':
      case 'aif':
        return 'audio/aiff';
      case 'wma':
        return 'audio/x-ms-wma';
      default:
        return 'audio/*';
    }
  }

  Future<String> getBitrate() async {
  try {
    final session =
        await FFprobeKit.getMediaInformation(audioFile.path);

    final mediaInfo = session.getMediaInformation();
    final streams = mediaInfo?.getStreams() ?? [];

    for (final stream in streams) {
      if (stream.getType() != 'audio') continue;

      final bitrate = int.tryParse(stream.getBitrate() ?? '');

      if (bitrate != null && bitrate > 0) {
        return '${(bitrate / 1000).round()} kb/s';
      }
    }

    return '-';
  } catch (e) {
    debugPrint('Failed to get audio bitrate: $e');
    return '-';
  }
}

  Future<AudioInfoData?> loadAudioInfo() async {
    try {
      if (!await audioFile.exists()) {
        return null;
      }

      final fileSize = await getFileSize();
      final modifiedDate = await getModifiedDate();
      final accessedDate = await getLastAccessedDate();
      final duration = await getDuration();

      return AudioInfoData(
        fileName: getFileName(),
        fileType: getAudioType(),
        extension: getFileExtension(),
        mimeType: getMimeType(),
        fileSize: formatBytes(fileSize),
        fileSizeBytes: fileSize,
        duration: formatDuration(duration),
        modifiedDate: formatDate(modifiedDate),
        lastAccessedDate: formatDate(accessedDate),
      );
    } catch (e) {
      debugPrint('Failed to load audio information: $e');
      return null;
    }
  }
}
