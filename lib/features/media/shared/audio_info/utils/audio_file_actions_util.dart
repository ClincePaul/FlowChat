import 'dart:io';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/storage/app_storage_type.dart';
import 'package:flowchat/core/utils/collection_save_utils.dart';
import 'package:flowchat/core/utils/share/share_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_audio_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:open_filex/open_filex.dart';

class AudioActionsUtils {
  AudioActionsUtils._();

  static Future<void> saveToCollection({ 
    required BuildContext context,
    required String filePath,
    required String fileName,
    required WidgetRef ref,
  }) async {
    final file = File(filePath);
    if (!await file.exists()) {
      if (!context.mounted) return;
      AppSoundService.play(AppSound.notification);
      AppStatusBanner.show(
        context: context,
        message: tr(context, 'saved_file_not_found'),
        icon:Icons.storage_outlined,
        position: AppStatusBannerPosition.top,
      );
      return;
    }

    if (!context.mounted) return;
    await CollectionSaveUtils.saveFile(
      context: context,
      sourceFile: file,
      type: AppStorageType.audio,
      fileName: fileName,
      onSaved: () => ref.read(audioViewModelProvider).loadAudio()
    );
  }

  static Future<void> share({required String filePath}) async {
    final audioPath = filePath;

    if (audioPath.isEmpty) {
      return;
    }

    final audioFile = File(audioPath);

    if (!await audioFile.exists()) {
      return;
    }

    await ShareUtils.shareAudio(audioFile);
  }
  
  static Future<void> openWith({
    required String filePath,
  }) async {
    if (filePath.isEmpty) {
      return;
    }

    final audioFile = File(filePath);

    if (!await audioFile.exists()) {
      return;
    }

    await OpenFilex.open(audioFile.path, type: 'audio/*');
  }
}
