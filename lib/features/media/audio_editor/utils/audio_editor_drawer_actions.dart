import 'dart:io';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_warning_dialog.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/shared/audio_info/audio_information/audio_info_sheet.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_coordinator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioEditorDrawerActions {
  AudioEditorDrawerActions._();

  static Future<void> showInfo({
    required BuildContext context,
    required WidgetRef ref,
    String? fileName,
  }) async {
    final audioPath = ref.read(audioEditorViewModelProvider.notifier).filePath;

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

  static Future<void> restoreOriginal({
    required BuildContext context,
    required WidgetRef ref,
  }) async {
    final viewModel = ref.read(audioEditorViewModelProvider.notifier);

    if (!viewModel.isEdited) {
      AppStatusBanner.show(
        context: context,
        message: tr(context, 'no_chnages_to_restore'),
        icon: Icons.settings_backup_restore_rounded,
        position: AppStatusBannerPosition.top,
      );
      return;
    }

    AppWarningDialog.show(
      context: context,
      title: tr(context, 'restore_original_title'),
      message: tr(context, 'restore_original_warning'),
      acceptText: tr(context, 'restore_original_confirm'),
      onAccept: () async {
        final restored = await viewModel.restoreOriginalAudio();
        if (!context.mounted) return;
        AppSoundService.play(AppSound.notification);
        AppStatusBanner.show(
          context: context,
          message: tr(
            context,
            restored ? 'audio_restored_successfully' : 'audio_restore_failed',
          ),
          icon: restored ? Icons.check_circle_outline : Icons.error_outline,
          position: AppStatusBannerPosition.top,
        );
        if (restored) {
          AudioEditorCoordinator.resetCurrentToolState(ref);
        }
      },
      onacceptTextFontsize: 14,
    );
  }

  static Future<void> confirmNavigation({
  required BuildContext context,
  required WidgetRef ref,
  required String title,
  required String message,
  required VoidCallback onConfirm,
}) async {
  AppWarningDialog.show(
    context: context,
    title: title,
    message: message,
    acceptText: tr(context, 'continue'),
    onAccept: () {
      if (!context.mounted) return;

      ref
          .read(audioEditorViewModelProvider.notifier)
          .pausePlayer();

      onConfirm();
    },
  );
}

}
