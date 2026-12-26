import 'dart:io';
import 'package:flowchat/features/media/converter/domain/entity/doc_output_format.dart';
import 'package:flowchat/features/media/converter/presentation/providers/document/doc_format_provider.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/document/doc_format_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;

class DocumentFormatViewModel extends Notifier<DocumentFormatState> {
  @override
  DocumentFormatState build() => const DocumentFormatState();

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
    required DocumentOutputFormat outputFormat,
    String? previousOutputPath,
  }) async {
    if (state.isConverting) return;

    final service = ref.read(documentConversionServiceProvider);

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
      ref.read(mediaInfoViewModelProvider.notifier).setFileConverted(true);
    } catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(
        isConverting: false,
        progress: 0,
        errorMessage: error.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  /// Deletes the original temp file, the converted copy, leftover hidden
  /// temp files and the dedicated temp directory. Call on converter back.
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

    if (currentPath != null && !p.equals(currentPath, originalPath)) {
      await deleteQuietly(currentPath);
    }

    final converted = state.convertedFilePath;
    if (converted != null &&
        !p.equals(converted, originalPath) &&
        (currentPath == null || !p.equals(converted, currentPath))) {
      await deleteQuietly(converted);
    }

    await deleteQuietly(originalPath);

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

    try {
      final directory = Directory(p.dirname(originalPath));
      if (await directory.exists() &&
          p.equals(
            p.normalize(p.dirname(directory.path)),
            p.normalize(Directory.systemTemp.path),
          ) &&
          p.basename(directory.path).startsWith('flowchat_document_edit_')) {
        await directory.delete(recursive: true);
      }
    } catch (_) {}

    if (ref.mounted) state = const DocumentFormatState();
  }
}