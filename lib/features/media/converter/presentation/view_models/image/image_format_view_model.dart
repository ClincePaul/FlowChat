import 'dart:io';
import 'package:flowchat/features/media/converter/domain/entity/image_output_format.dart';
import 'package:flowchat/features/media/converter/presentation/providers/image/image_format_provider.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/image/image_format_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

class ImageFormatViewModel extends Notifier<ImageFormatState> {
  @override
  ImageFormatState build() => const ImageFormatState();

  void selectFormat(String formatId) {
    if (state.isConverting) return;
    state = state.copyWith(
      selectedFormatId: formatId,
      clearError: true,
      clearConvertedFilePath: true,
    );
  }

  Future<void> convert({
    required String inputPath,
    required ImageOutputFormat outputFormat,
    String? previousOutputPath,
  }) async {
    if (state.isConverting) return;

    final service = ref.read(imageConversionServiceProvider);

    state = state.copyWith(
      selectedFormatId: outputFormat.id,
      isConverting: true,
      progress: 0,
      clearError: true,
      clearConvertedFilePath: true,
    );

    try {
      final convertedFile = await service.convert(
        inputPath: inputPath,
        outputFormat: outputFormat,
        previousOutputPath: previousOutputPath,
      );

     // if (!ref.mounted) return;
      if (!ref.mounted) {
        // Screen was closed while converting: nobody else will clean this up.
        try {
          if (await convertedFile.exists()) await convertedFile.delete();
        } catch (_) {}
        return;
      }

      state = state.copyWith(
        isConverting: false,
        progress: 1,
        convertedFilePath: convertedFile.path,
        clearError: true,
      );
    ref
    .read(mediaInfoViewModelProvider.notifier)
    .setFileConverted(true);
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isConverting: false,
        progress: 0,
        errorMessage: error.toString(),
      );
    }
  }

// Deletes original temp file, current converted copy and leftover temp files.
Future<void> deleteFiles({
  required String originalPath,
  String? currentPath,
}) async {
  Future<void> deleteQuietly(String path) async {
    try {
      final f = File(path);
      if (await f.exists()) await f.delete();
    } catch (_) {}
  }

  // 1. Delete the converted copy currently shown.
  if (currentPath != null && !p.equals(currentPath, originalPath)) {
    await deleteQuietly(currentPath);
  }

  // 2. Delete the previous converted copy, if it is different.
  final converted = state.convertedFilePath;

  if (converted != null &&
      !p.equals(converted, originalPath) &&
      (currentPath == null || !p.equals(converted, currentPath))) {
    await deleteQuietly(converted);
  }

  // 3. Delete the original temporary editing file.
  await deleteQuietly(originalPath);

  // 4. Delete hidden FFmpeg conversion files.
  try {
    final dir = Directory(p.dirname(originalPath));

    if (await dir.exists()) {
      await for (final e in dir.list()) {
        if (e is File &&
            p.basename(e.path).startsWith('.flowchat_conversion_')) {
          await deleteQuietly(e.path);
        }
      }
    }
  } catch (_) {}

  // 5. Delete the dedicated image editing temporary directory.
  try {
    final directory = Directory(p.dirname(originalPath));
    if (p.basename(directory.path).startsWith('flowchat_image_edit_') &&
        await directory.exists()) {
      await directory.delete(recursive: true);
    }
  } catch (_) {}

  if (ref.mounted) {
    state = const ImageFormatState();
  }
}

}