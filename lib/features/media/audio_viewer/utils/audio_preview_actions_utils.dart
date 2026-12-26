import 'dart:io';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/features/media/shared/audio_info/audio_information/audio_info_sheet.dart';
import 'package:flowchat/features/media/audio_viewer/utils/audio_edit_temp_copy_service.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AudioPreviewActionsUtils {
  AudioPreviewActionsUtils._();

  static Future<({String filePath, bool isEdited})?> editAudio({
    required BuildContext context,
    required String fileName,
    required String filePath,
    required VoidCallback onStopPlayer,
  }) async {
    onStopPlayer();
    if (!context.mounted) return null;
    const tempCopyService = AudioEditTempCopyService();
    try {
      final tempFilePath = await tempCopyService.createCopy(
        sourcePath: filePath,
      );
      if (!context.mounted) {
        await tempCopyService.deleteCopy(tempFilePath);
        return null;
      }
      final result = await context.push<({String filePath, bool isEdited})>(
        RoutePaths.audioEdit,
        extra: (fileName: fileName, filePath: tempFilePath),
      );
      if (result == null || !result.isEdited) {
        await tempCopyService.deleteCopy(tempFilePath);
      }
      return result;
    } catch (e) {
      rethrow;
    }
  }


  static Future<void> showInfo({
    required BuildContext context,
    required String filePath,
    required String fileName,
  }) async {
    final audioPath = filePath;

    if (audioPath.isEmpty) {
      return;
    }

    final audioFile = File(audioPath);

    if (!await audioFile.exists()) {
      return;
    }
    if (!context.mounted) {
      return;
    }
    await showAppBottomSheet(
      context: context,
      child: SizedBox(
        height: 435,
        child: AudioInfoOverlay(audioFile: audioFile, fileName: fileName),
      ),
    );
  }

}
