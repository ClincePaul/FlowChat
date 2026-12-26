import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flowchat/core/errors/app_error.dart';
import 'package:flowchat/core/errors/app_error_types.dart';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/error_presenter.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flutter/material.dart';

class SaveFileLocallyService {
 //used to save loacal files includes docs,images,videos,audios etc 
 //below method is used fpr showing teh warning messages
  static Future<void> saveFileLocally({
    required BuildContext context,
    required String fileName,
    required String filePath,
  }) async {
    final audioDownloadService = SaveFileLocallyService();
    final result = await audioDownloadService.saveFile(
      filePath: filePath,
      fileName: fileName,
    );

    if (!context.mounted) return;

    switch (result) {
      case 'file_not_found':
        ErrorPresenter.show(
          context,
          'saved_file_not_found',
          const AppError(
            type: AppErrorType.invalidArgument,
            messageKey: 'saved_file_not_found',
          ),
        );
        break;

      case 'cancelled':
        AppSoundService.play(AppSound.notification);

        AppStatusBanner.show(
          context: context,
          message: tr(context, 'saved_cancelled'),
          icon: Icons.file_download_off,
          position: AppStatusBannerPosition.top,
        );
        break;

      case 'error':
        ErrorPresenter.show(
          context,
          'download_error',
          const AppError(type: AppErrorType.unknown, messageKey: 'saved_error'),
        );
        break;

      default:
        AppSoundService.play(AppSound.notification);
        AppStatusBanner.show(
          context: context,
          message: tr(context, 'saved_success'),
          icon: Icons.check_circle,
          position: AppStatusBannerPosition.top,
        );
        break;
    }
  }


//belwo method is teh real fiel saver 
  Future<String> saveFile({
    required String filePath,
    required String fileName,
  }) async {
    try {
      final sourceFile = File(filePath);

      if (!await sourceFile.exists()) {
        return 'file_not_found';
      }

      final savedPath = await FilePicker.saveFile(
        dialogTitle: 'Save File',
        fileName: fileName,
        bytes: await sourceFile.readAsBytes(),
      );

      if (savedPath == null || savedPath.isEmpty) {
        return 'cancelled';
      }

      return savedPath;
    } catch (_) {
      return 'error';
    }
  }
}
