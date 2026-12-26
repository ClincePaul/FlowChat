import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:flowchat/features/media/converter/domain/entity/image_output_format.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image/image.dart' as img;
import 'package:path/path.dart' as p;

class ImageConversionService {
  const ImageConversionService();

  /// Output formats encoded by the platform (native) encoder.
  static const _nativeOutputs = {'webp'};

  /// Source extensions the native decoder can read.
  static const _nativeInputs = {
    '.jpg', '.jpeg', '.png', '.webp', '.heic', '.heif', '.gif', '.bmp',
  };

  Future<File> convert({
    required String inputPath,
    required ImageOutputFormat outputFormat,
    String? previousOutputPath, // earlier converted file, deleted after success
  }) async {
    final inputFile = File(inputPath);
    if (!await inputFile.exists()) {
      throw Exception('The source image file does not exist.');
    }

    // Plain values only: nothing heavy is captured by the isolate.
    final formatId = outputFormat.id;
    final extension = outputFormat.extension;

    final directory = p.dirname(inputPath);
    final baseName = p.basenameWithoutExtension(inputPath);
    final outputPath = p.join(directory, '$baseName$extension');

    // Safety: never overwrite the original.
    if (p.equals(inputPath, outputPath)) {
      throw Exception('Output would overwrite the original file.');
    }

    final timestamp = DateTime.now().microsecondsSinceEpoch;
    final intermediateFile = File(
      p.join(directory, '.flowchat_conversion_$timestamp$extension'),
    );
    final sourceTempFile = File(
      p.join(directory, '.flowchat_conversion_src_$timestamp.png'),
    );

    try {
      var sourcePath = inputPath;
      final ext = p.extension(inputPath).toLowerCase();

      if (_nativeOutputs.contains(formatId)) {
        // Native encoder: make sure it can read the source.
        if (!_nativeInputs.contains(ext)) {
          final ok = await _runDartEncode(
            inputPath,
            sourceTempFile.path,
            'png',
          );
          if (!ok) throw Exception('Could not decode the source image.');
          sourcePath = sourceTempFile.path;
        }
        await _encodeNative(sourcePath, intermediateFile.path);
      } else {
        final ok = await _runDartEncode(
          sourcePath,
          intermediateFile.path,
          formatId,
        );
        if (!ok) throw Exception('Image conversion failed.');
      }

      if (!await intermediateFile.exists() ||
          await intermediateFile.length() == 0) {
        throw Exception('Conversion produced an empty or missing file.');
      }

      // Replace an older converted file with the same name, if any.
      final outputFile = File(outputPath);
      if (await outputFile.exists()) await outputFile.delete();
      await intermediateFile.rename(outputPath);

      // Remove the previous converted file.
      if (previousOutputPath != null &&
          !p.equals(previousOutputPath, inputPath) &&
          !p.equals(previousOutputPath, outputPath)) {
        await _deleteQuietly(File(previousOutputPath));
        await _evict(File(previousOutputPath));
      }

      // Same path may have been shown before -> drop the stale cached image.
      await _evict(outputFile);

      return outputFile;
    } finally {
      await _deleteQuietly(intermediateFile);
      await _deleteQuietly(sourceTempFile);
    }
  }

  // Static + plain arguments = safe to send to the isolate.
  static Future<bool> _runDartEncode(
    String inputPath,
    String outputPath,
    String formatId,
  ) {
    return Isolate.run(
      () => _encodeWithDartImage(inputPath, outputPath, formatId),
    );
  }

  // ---- WebP / HEIC (native encoder) ----
  // Future<void> _encodeNative(
  //   String sourcePath,
  //   String outPath,
  //   String formatId,
  // ) async {
  //   final format =
  //       formatId == 'heic' ? CompressFormat.heic : CompressFormat.webp;
  //   final bytes = await FlutterImageCompress.compressWithFile(
  //     sourcePath,
  //     format: format,
  //     quality: 90,
  //     // Huge min size = keep original resolution (no downscale).
  //     minWidth: 100000,
  //     minHeight: 100000,
  //     keepExif: false,
  //   );
  //   if (bytes == null || bytes.isEmpty) {
  //     throw Exception('${formatId.toUpperCase()} conversion failed.');
  //   }
  //   await File(outPath).writeAsBytes(bytes, flush: true);
  // }
    // ---- WebP (native encoder) ----
  Future<void> _encodeNative(String sourcePath, String outPath) async {
    final bytes = await FlutterImageCompress.compressWithFile(
      sourcePath,
      format: CompressFormat.webp,
      quality: 90,
      // Huge min size = keep original resolution (no downscale).
      minWidth: 100000,
      minHeight: 100000,
      keepExif: false,
    );
    if (bytes == null || bytes.isEmpty) {
      throw Exception('WebP conversion failed.');
    }
    await File(outPath).writeAsBytes(bytes, flush: true);
  }

  Future<void> _evict(File file) async {
    try {
      await FileImage(file).evict();
    } catch (_) {}
  }

  Future<void> _deleteQuietly(File file) async {
    try {
      if (await file.exists()) await file.delete();
    } catch (_) {
      // Cleanup failure must not invalidate a successful conversion.
    }
  }
}

// ---- Runs inside an isolate. Must be top-level. ----
Future<bool> _encodeWithDartImage(
  String inputPath,
  String outputPath,
  String formatId,
) async {
  final inBytes = await File(inputPath).readAsBytes();

  // Detects the format from content, not from the file extension.
  var image = img.decodeImage(inBytes);
  if (image == null) return false;

  // Apply EXIF rotation so phone photos are not rotated after conversion.
  image = img.bakeOrientation(image);

  if (image.hasPalette) {
    image = image.convert(numChannels: image.hasAlpha ? 4 : 3);
  }

  Uint8List bytes;

  switch (formatId) {
    case 'jpg':
      // JPG has no transparency -> flatten on white.
      if (image.hasAlpha) {
        final bg = img.Image(width: image.width, height: image.height);
        img.fill(bg, color: img.ColorRgb8(255, 255, 255));
        img.compositeImage(bg, image);
        image = bg;
      }
      bytes = img.encodeJpg(image, quality: 90);
      break;

    case 'png':
      bytes = img.encodePng(image);
      break;

    case 'gif':
      bytes = img.encodeGif(image);
      break;

    case 'bmp':
      bytes = img.encodeBmp(image);
      break;

    case 'ico':
      // ICO max size is 256x256.
      if (image.width > 256 || image.height > 256) {
        image = image.width >= image.height
            ? img.copyResize(image, width: 256)
            : img.copyResize(image, height: 256);
      }
      bytes = img.encodeIco(image);
      break;

    default:
      return false;
  }

  if (bytes.isEmpty) return false;
  await File(outputPath).writeAsBytes(bytes, flush: true);
  return true;
}