import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/audio/audio_player/audio_player_widget.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_merge_provider.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SelectedMergeAudio extends ConsumerWidget {
  final Color cardColor;

  const SelectedMergeAudio({
    super.key,
    required this.cardColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mergeState = ref.watch(mergeViewModelProvider);
    final mergeViewModel = ref.read(mergeViewModelProvider.notifier);

    const mergeColor = AppColors.audiomerge;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        const SizedBox(width: AppSpacing.xs),

        Expanded(
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(
                width: 1,
                color: AppThemeColors.languagePickerSheetBorderColor(
                  context,
                ).withValues(alpha: 0.2),
              ),
              borderRadius: BorderRadius.circular(AppRadius.xs),
            ),
            child: VoiceMessagePlayer(
              filePath: mergeState.selectedAudioPath,
              autoPlay: false,
              activeColor: mergeColor,
              backgroundColor: cardColor,
            ),
          ),
        ),

        const SizedBox(width: AppSpacing.sm),

        Container(
          height: 35,
          width: 32,
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: AppColors.remove.withValues(alpha: 0.4),
            ),
            borderRadius: BorderRadius.circular(AppRadius.xxs),
          ),
          child: AppIconButton(
            icon: Icons.delete,
            onTap: () {
              HapticUtils.tap();
              AppSoundService.play(AppSound.delete);
              mergeViewModel.removeSelectedAudio();
            },
            size: AppIconSize.iconxxl,
            containerSize: 35,
            color: AppColors.remove,
          ),
        ),

        const SizedBox(width: AppSpacing.xs),
      ],
    );
  }
}