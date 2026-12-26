import 'dart:io';
import 'package:flowchat/core/services/media/media_compression_service.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/crop_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_coordinator.dart';
import 'package:flowchat/features/media/image_editor/utils/crop_transform_utils.dart';
import 'package:flowchat/features/media/image_editor/utils/image_saver_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImageExportService {
  ImageExportService();

  final MediaCompressionService _compressionService = MediaCompressionService();

  Future<File?> export({
    required WidgetRef ref,
    required GlobalKey boundaryKey,
  }) async {
    try {
      // Step 1: Capture widget as PNG
      final savedPath = await ImageSaverUtils.captureAndSave(boundaryKey);

      if (savedPath == null) {
        return null;
      }

      File resultFile = File(savedPath);

      // Step 2: Apply crop (if any) BEFORE compression
      final cropState = ref.read(cropViewModelProvider);
      if (cropState.hasCrop) {
        final effectiveRect = CropTransformUtils.effectiveCropRect(cropState);
        resultFile = await ImageCropUtils.cropToRect(resultFile, effectiveRect);
      }

      // Step 3: Compress PNG -> JPEG  (fixed: compress resultFile, not savedPath)
      final compressedFile = await _compressionService.compress(resultFile);

      // Step 4: Reset editor state
      EditorCoordinator.reset(ref);

      // Step 5: Return compressed file
      return compressedFile;
    } catch (e, stack) {
      debugPrint('Image export failed: $e');
      debugPrintStack(stackTrace: stack);
      return null;
    }
  }
}
