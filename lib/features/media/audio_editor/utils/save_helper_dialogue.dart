import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_warning_dialog.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/audio_editor/domain/entity/audio_edit_tool_entity.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_coordinator.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioEditWarningDialogUtils {
  const AudioEditWarningDialogUtils._();

  static void showUnsavedChangesDialog({
    required BuildContext context,
    required WidgetRef ref,
    required AudioEditToolEntity targetTool,
  }) {
    AppWarningDialog.show(
      context: context,
      title: tr(context, 'unsaved_title'),
      message: tr(context, 'audio_save_replace_message'),
      acceptText: tr(context, 'audio_save_replace'),
      onacceptTextFontsize: 14,
      onAccept: () async {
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
        try {
          final audioEditorViewModel = ref.read(
            audioEditorViewModelProvider.notifier,
          );
          final saved = await audioEditorViewModel.saveAudio();
          await Future.delayed(const Duration(milliseconds: 100));
          if (!context.mounted) return;
          if (!saved) {
            AppSoundService.play(AppSound.notification);
            AppStatusBanner.show(
              context: context,
              message: tr(context, 'audio_save_failed'), // add this key
              icon: Icons.error_outline,
              position: AppStatusBannerPosition.top,
            
            );
            return;
          }
          AppSoundService.play(AppSound.notification);
          AppStatusBanner.show(
            context: context,
            message: tr(context, 'audio_saved_successfully'),
            icon: Icons.check_circle_outline,
            position: AppStatusBannerPosition.top,
          );

          AudioEditorCoordinator.resetCurrentToolState(ref);
          // Remove old tool selection.
          audioEditorViewModel.clearSelectedTool();
          // Now open the newly requested tool.
          await audioEditorViewModel.selectTool(targetTool);
        } finally {
          if (loaderContext != null && loaderContext!.mounted) {
            Navigator.of(loaderContext!).pop();
          }
        }
      },
      onDecline: () async {
        if (!context.mounted) {
          return;
        }
        final audioEditorViewModel = ref.read(
          audioEditorViewModelProvider.notifier,
        );
        await AudioEditorCoordinator.resetCurrentTool(ref);
        audioEditorViewModel.clearActiveToolRange();
        audioEditorViewModel.setHasUnsavedChanges(false);
        audioEditorViewModel.clearSelectedTool();
        if (!context.mounted) {
          return;
        }
        AppSoundService.play(AppSound.notification);
        AppStatusBanner.show(
          context: context,
          message: tr(context, 'audio_changes_discarded'),
          icon: Icons.deselect,
          position: AppStatusBannerPosition.top,
        );

        await Future.delayed(const Duration(milliseconds: 50));
        await audioEditorViewModel.selectTool(targetTool);
      },
    );
  }

  static void showhandleBackDialog({
    required BuildContext context,
    required VoidCallback onAccept,
    required VoidCallback onDiscard,
  }) {
    AppWarningDialog.show(
      context: context,
      title: tr(context, 'unsaved_title'),
      message: tr(context, 'audio_save_replace_message'),
      acceptText: tr(context, 'audio_save_replace'),
      onAccept: onAccept,
      onDecline: onDiscard,
      onacceptTextFontsize: 14,
    );
  }
}
