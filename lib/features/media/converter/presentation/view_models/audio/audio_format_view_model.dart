import 'dart:io';
import 'package:flowchat/features/media/converter/domain/entity/audio_output_format.dart';
import 'package:flowchat/features/media/converter/presentation/providers/audio/audio_format_provider.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/audio/audio_format_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

class AudioFormatViewModel extends Notifier<AudioFormatState> {
  @override
  AudioFormatState build() => const AudioFormatState();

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
    required AudioOutputFormat outputFormat,
    String? previousOutputPath,
    String? fileNmae,
  }) async {
    if (state.isConverting) return;

    final service = ref.read(audioConversionServiceProvider);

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

      if (!ref.mounted) return;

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

  /// Deletes the original (temp) file, the current converted copy,
  /// and any leftover hidden conversion temp files.
  /// Call this when the user presses back on the converter screen.
  Future<void> deleteFiles({
    required String originalPath,
    String? currentPath, // file currently shown (original or converted)
  }) async {
    Future<void> deleteQuietly(String path) async {
      try {
        final f = File(path);
        if (await f.exists()) await f.delete();
      } catch (_) {}
    }

    // 1. Converted copy currently shown (if different from the original).
    if (currentPath != null && !p.equals(currentPath, originalPath)) {
      await deleteQuietly(currentPath);
    }

    // 2. Converted copy from the last conversion (covers any mismatch).
    final converted = state.convertedFilePath;
    if (converted != null &&
        !p.equals(converted, originalPath) &&
        (currentPath == null || !p.equals(converted, currentPath))) {
      await deleteQuietly(converted);
    }

    // 3. The original temp file passed from the edit screen.
    await deleteQuietly(originalPath);

    // 4. Hidden temp files left by FFmpeg in the same folder.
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

    // 5. Delete the dedicated editing temporary directory.
    // 5. Delete the dedicated editing temporary directory.
    try {
      final directory = Directory(p.dirname(originalPath));
      final systemTemp = Directory.systemTemp;
      if (await directory.exists() &&
          p.equals(
            p.normalize(p.dirname(directory.path)),
            p.normalize(systemTemp.path),
          ) &&
          p.basename(directory.path).startsWith('flowchat_audio_edit_')) {
        await directory.delete(recursive: true);
      }
    } catch (_) {}

    if (ref.mounted) {
      state = const AudioFormatState();
    }
  }
}
