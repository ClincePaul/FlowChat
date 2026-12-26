import 'dart:io';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/storage/app_storage_exception.dart';
import 'package:flowchat/core/storage/app_storage_service.dart';
import 'package:flowchat/core/storage/app_storage_type.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flutter/material.dart';

class CollectionSaveUtils {
  CollectionSaveUtils._();

  static final AppStorageService _storageService = AppStorageService();

  
static Future<bool> saveFile({
  required BuildContext context,
  required File sourceFile,
  required AppStorageType type,
  required String fileName,
  required Future<void> Function() onSaved,
}) async {
  // STEP 1: Save the actual file.
  try {
    await _storageService.initialize();

    await _storageService.saveFile(
      sourceFile: sourceFile,
      type: type,
      fileName: fileName,
    );
  } on AppStorageLimitException catch (e) {
    if (!context.mounted) return false;

    _showMessage(
      context: context,
      message: tr(context, e.message),
      icon: Icons.sd_storage_rounded,
    );

    return false;
  } catch (e, stackTrace) {
    debugPrint('File save failed: $e');
    debugPrintStack(stackTrace: stackTrace);

    if (!context.mounted) return false;

    _showMessage(
      context: context,
      message: tr(context, 'something_went_wrong'),
      icon: Icons.error_outline_rounded,
    );

    return false;
  }

  // STEP 2: Refresh the collection separately.
  try {
    await onSaved();
  } catch (e, stackTrace) {
    debugPrint('Collection refresh failed: $e');
    debugPrintStack(stackTrace: stackTrace);
  }

  // STEP 3: Show successful save notification.
  if (!context.mounted) return true;

  _showMessage(
    context: context,
    message: tr(context, 'file_saved_successfully'),
    icon: Icons.check_circle_outline_rounded,
  );

  return true;
}


  static void _showMessage({
    required BuildContext context,
    required String message,
    required IconData icon,
  }) {
    AppSoundService.play(AppSound.notification);

    AppStatusBanner.show(context: context, message: message, icon: icon);
  }
}
