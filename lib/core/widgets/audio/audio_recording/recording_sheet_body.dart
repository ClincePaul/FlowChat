import 'package:flowchat/core/services/audio/audio_recorder_service.dart';
import 'package:flowchat/core/widgets/audio/audio_player/audio_player_widget.dart';
import 'package:flowchat/core/widgets/audio/audio_recording/recording_waveform.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class RecordingSheetBody extends StatelessWidget {
  final Color iconColor;
  final VoidCallback? onSendClicked;
  final RecordingState recordings;
  final Color themeColor;
  final String? recordingPath;

  const RecordingSheetBody({
    super.key,
    required this.iconColor,
    required this.onSendClicked,
    required this.recordings,
    required this.themeColor,
    this.recordingPath,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: AppSpacing.xs),

        // Expanded(child: RecordingWaveform(levels: recordings.levels)),
        Expanded(
          child: recordings.isPaused && recordings.previewPath != null
              ? Container(
                  decoration: BoxDecoration(
                    border: Border.all(
                      width: 0.5,
                      color: AppThemeColors.textFieldSuffixIconColor(context),
                    ),
                    borderRadius: BorderRadius.circular(AppRadius.xsPlus),
                  ),
                  child: VoiceMessagePlayer(
                    key: ValueKey(recordings.previewPath),
                    filePath: recordings.previewPath!,
                    autoPlay: false,
                    activeColor: Colors.blue,
                    backgroundColor: AppThemeColors.cardColor(context),
                  ),
                )
              : RecordingWaveform(levels: recordings.levels),
        ),

        const SizedBox(width: AppSpacing.sm),

        AppIconButton(
          icon: Icons.arrow_upward_outlined,
          onTap: onSendClicked,
          size: AppIconSize.iconxxl,
          color: Colors.white,
          containerSize: 42,
          backgroundColor: themeColor,
          borderColor: Colors.grey.withValues(alpha: 0.3),
          borderWidth: 0.5,
          borderRadius: BorderRadius.circular(AppRadius.sm),
        ),
      ],
    );
  }
}
