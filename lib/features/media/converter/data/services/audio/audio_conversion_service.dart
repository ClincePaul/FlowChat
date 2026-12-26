import 'dart:io';
import 'package:ffmpeg_kit_flutter_new_audio/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new_audio/return_code.dart';
import 'package:path/path.dart' as p;
import 'package:flowchat/features/media/converter/domain/entity/audio_output_format.dart';

class AudioConversionService {
  const AudioConversionService();

  Future<File> convert({
  required String inputPath,
  required AudioOutputFormat outputFormat,
  String? previousOutputPath, // earlier converted file, deleted after success
}) async {
  final inputFile = File(inputPath);

  if (!await inputFile.exists()) {
    throw Exception('The source audio file does not exist.');
  }

  final directory = p.dirname(inputPath);
  final baseName = p.basenameWithoutExtension(inputPath);
  final outputPath = p.join(directory, '$baseName${outputFormat.extension}');

  // Safety: never overwrite the original.
  if (p.equals(inputPath, outputPath)) {
    throw Exception('Output would overwrite the original file.');
  }

  final timestamp = DateTime.now().microsecondsSinceEpoch;
  final intermediatePath = p.join(
    directory,
    '.flowchat_conversion_$timestamp${outputFormat.extension}',
  );
  final intermediateFile = File(intermediatePath);

  try {
    final arguments = <String>[
      '-y',
      '-i',
      inputPath,
      '-map',
      '0:a:0',
      '-vn',
      '-map_metadata',
      '0',
      '-c:a',
      outputFormat.encoder,
      ..._encodingOptions(outputFormat.id),
      '-f',
      outputFormat.muxer,
      intermediatePath,
    ];

    final session = await FFmpegKit.executeWithArguments(arguments);
    final returnCode = await session.getReturnCode();

    if (!ReturnCode.isSuccess(returnCode)) {
      final logs = await session.getAllLogsAsString() ?? '';
      throw Exception(
        'Audio conversion failed.${logs.isNotEmpty ? '\n$logs' : ''}',
      );
    }

    if (!await intermediateFile.exists() ||
        await intermediateFile.length() == 0) {
      throw Exception('Conversion produced an empty or missing file.');
    }

    // Replace an older converted file with the same name, if any.
    final outputFile = File(outputPath);
    if (await outputFile.exists()) {
      await outputFile.delete();
    }
    await intermediateFile.rename(outputPath);

    // Remove the previous converted file (e.g. the .flac when moving to .ac3).
    if (previousOutputPath != null &&
        !p.equals(previousOutputPath, inputPath) &&
        !p.equals(previousOutputPath, outputPath)) {
      await _deleteQuietly(File(previousOutputPath));
    }

    return outputFile;
  } finally {
    await _deleteQuietly(intermediateFile);
  }
}

  List<String> _encodingOptions(String formatId) {
    switch (formatId.toLowerCase()) {
      case 'mp3':
        // Variable bitrate: quality-based, not a fixed bitrate.
        return ['-q:a', '2'];

      case 'wav':
        // PCM WAV; no MP3 bitrate settings.
        return ['-sample_fmt', 's16'];

      case 'flac':
        return ['-compression_level', '5'];

      case 'aac':
      case 'm4a':
        return ['-b:a', '192k'];

      case 'ogg':
        return ['-q:a', '5'];

      case 'opus':
        return ['-b:a', '128k'];

      case 'aiff':
        return ['-sample_fmt', 's16'];

      case 'ac3':
        return ['-b:a', '192k'];

      default:
        // Don't apply an unrelated format's encoding options.
        return [];
    }
  }

  Future<void> _deleteQuietly(File file) async {
    try {
      if (await file.exists()) {
        await file.delete();
      }
    } catch (_) {
      // Cleanup failure must not invalidate an already successful conversion.
    }
  }
}
