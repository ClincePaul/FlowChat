import 'dart:io';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/image_boundry_provider.dart';
import 'package:flowchat/features/media/image_editor/services/image_export_service.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImageSaveCoordinator {
  static Future<File?> save({
    required BuildContext context,
    required WidgetRef ref,
  }) async {
    BuildContext? loaderContext;

    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: AppColors.loadingBarrierColor.withValues(alpha: 0.07),
      builder: (ctx) {
        loaderContext = ctx;
        return const AppLoadingDialog();
      },
    );

    File? exportedFile;

    try {
      exportedFile = await ImageExportService().export(
        ref: ref,
        boundaryKey: ref.read(editBoundaryKeyProvider),
      );
    } finally {
      if (loaderContext != null && loaderContext!.mounted) {
        Navigator.of(loaderContext!).pop();
      }
    }

    if (!context.mounted) {
      return null;
    }

    if (exportedFile == null) {
      AppSoundService.play(AppSound.notification);
      AppStatusBanner.show(
        context: context,
        message: tr(context, "img_save_failed"),
        icon: Icons.error_outline,
        position: AppStatusBannerPosition.top,
      );
    }

    return exportedFile;
  }
}
