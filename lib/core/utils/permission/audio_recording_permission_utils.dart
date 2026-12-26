import 'dart:io';
import 'package:flowchat/core/services/audio/audio_recorder_service.dart';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/audio/audio_recording/audio_recording_widget.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_permission_dialogue.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';

Future<void> showAudioRecordingSheet(
  BuildContext context, {
  required ValueChanged<File> onSend,
}) async {
  if (!context.mounted) return;

  var status = await AudioRecordingService.checkPermission();

  // Not granted yet: ask (the OS shows the popup only if it still allows it)
  if (status == MicPermissionStatus.denied) {
    status = await AudioRecordingService.requestPermission();
  }

  if (!context.mounted) return;

  switch (status) {
    case MicPermissionStatus.granted:
      showAppBottomSheet(
        context: context,
        child: SizedBox(
          height: 170,
          child: AudioRecordingBottomSheet(onSend: onSend),
        ),
      );
      break;

    case MicPermissionStatus.denied:
      AppSoundService.play(AppSound.notification);
      AppStatusBanner.show(
        context: context,
        message: tr(context,'microphone_permission'),
        icon: Icons.mic_off_outlined,
        position: AppStatusBannerPosition.top,
      );
      break;

    case MicPermissionStatus.permanentlyDenied:
      OpenSettingsDialog.show(
        context,
        colorShade: AppColors.audioPermission,
        title: tr(context,'microphone_access_needed'),
        message: tr(context, 'microphone_permission_message'),
        permissionIcon: Icons.mic_none_rounded,
        );
      break;
  }
}
