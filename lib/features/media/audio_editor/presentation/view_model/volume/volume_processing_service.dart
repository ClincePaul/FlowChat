import 'dart:io';
import 'package:ffmpeg_kit_flutter_new_audio/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new_audio/return_code.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_codec_utils.dart';

class VolumeProcessingService {
  const VolumeProcessingService();

Future<void> process({
  required String inputPath,
  required String outputPath,
  required Duration start,
  required Duration end,
  required Duration totalDuration, // NEW
  required double volume,
  required double leftVolume,
  required double rightVolume,
  required double balance,
  required double stereoWidth,
  required double compressor,
  required double bass,
  required double treble,
  required bool normalize,
}) async {
  final effects = _buildEffects(
    volume: volume,
    leftVolume: leftVolume,
    rightVolume: rightVolume,
    balance: balance,
    stereoWidth: stereoWidth,
    compressor: compressor,
    bass: bass,
    treble: treble,
    normalize: normalize,
  );
  if (effects.isEmpty) {
    throw Exception('No volume adjustments were selected.');
  }
  final filterComplex = _buildFilterComplex(
    effects: effects,
    start: start,
    end: end,
    totalDuration: totalDuration,
  );
  final arguments = [
    '-y',
    '-i',
    inputPath,
    '-filter_complex',
    filterComplex,
    '-map',
    '[out]',
    ...AudioCodecUtils.arguments(inputPath),
    outputPath,
  ];
  final session = await FFmpegKit.executeWithArguments(arguments);
  final returnCode = await session.getReturnCode();
  if (!ReturnCode.isSuccess(returnCode)) {
    final output = await session.getOutput();
    await _deleteIfExists(outputPath);
    throw Exception(
      'FFmpeg volume processing failed.'
      '${output == null || output.isEmpty ? '' : '\n$output'}',
    );
  }
  if (!await File(outputPath).exists()) {
    throw Exception('Processed volume audio file was not created.');
  }
}

String _buildFilterComplex({
  required String effects,
  required Duration start,
  required Duration end,
  required Duration totalDuration,
}) {
  const sampleRate = 44100;
  final s = _formatSeconds(start);
  final e = _formatSeconds(end);
  final hasBefore = start > Duration.zero;
  final hasAfter = end < totalDuration;
  if (!hasBefore && !hasAfter) {
    return '[0:a]aresample=$sampleRate,$effects,aresample=$sampleRate[out]';
  }

  final parts = <String>[];
  final labels = <String>[];
  final splitCount = 1 + (hasBefore ? 1 : 0) + (hasAfter ? 1 : 0);
  final splitLabels = List.generate(splitCount, (i) => '[s$i]');
  parts.add(
    '[0:a]aresample=$sampleRate,asplit=$splitCount${splitLabels.join()}',
  );
  var i = 0;
  if (hasBefore) {
    parts.add('${splitLabels[i++]}atrim=start=0:end=$s,asetpts=PTS-STARTPTS[pre]');
    labels.add('[pre]');
  }
  parts.add(
    '${splitLabels[i++]}atrim=start=$s:end=$e,asetpts=PTS-STARTPTS,'
    '$effects,aresample=$sampleRate[mid]',
  );
  labels.add('[mid]');
  if (hasAfter) {
    parts.add('${splitLabels[i++]}atrim=start=$e,asetpts=PTS-STARTPTS[post]');
    labels.add('[post]');
  }
  parts.add('${labels.join()}concat=n=${labels.length}:v=0:a=1[out]');
  return parts.join(';');
}

String _buildEffects({
  required double volume,
  required double leftVolume,
  required double rightVolume,
  required double balance,
  required double stereoWidth,
  required double compressor,
  required double bass,
  required double treble,
  required bool normalize,
}) {
  final filters = <String>[];
  if (volume != 0.75) {
    filters.add('volume=${volume.toStringAsFixed(3)}');
  }
  double leftGain = leftVolume;
  double rightGain = rightVolume;
  if (balance != 0.5) {
    final b = (balance - 0.5) * 2.0; // -1 (left) .. 1 (right)
    if (b > 0) leftGain *= 1.0 - b;
    if (b < 0) rightGain *= 1.0 + b;
  }
  if (leftGain != 1.0 || rightGain != 1.0) {
    filters.add(
      'pan=stereo|'
      'FL=${leftGain.toStringAsFixed(3)}*FL|'
      'FR=${rightGain.toStringAsFixed(3)}*FR',
    );
  }
  if (stereoWidth != 1.0) {
    filters.add('extrastereo=m=${stereoWidth.toStringAsFixed(3)}');
  }
  if (compressor != 0.0) {
    final threshold = -40.0 + (compressor * 35.0);
    final ratio = 1.0 + (compressor * 9.0);
    filters.add(
      'acompressor=threshold=${threshold.toStringAsFixed(2)}dB:'
      'ratio=${ratio.toStringAsFixed(2)}:attack=20:release=250',
    );
  }
 if (bass != 0.5) {
  final g = (bass - 0.5) * 24.0;
  filters.add('bass=g=${g.toStringAsFixed(2)}:f=100');
}
if (treble != 0.5) {
  final g = (treble - 0.5) * 24.0;
  filters.add('treble=g=${g.toStringAsFixed(2)}:f=3000');
}
  if (normalize) {
    filters.add('loudnorm=I=-16:TP=-1.5:LRA=11');
  }
  return filters.join(',');
}

String _formatSeconds(Duration duration) {
    return (duration.inMicroseconds / Duration.microsecondsPerSecond)
        .toStringAsFixed(6);
}

Future<void> _deleteIfExists(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
