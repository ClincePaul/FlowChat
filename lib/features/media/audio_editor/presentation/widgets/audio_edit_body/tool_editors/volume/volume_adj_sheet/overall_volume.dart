import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_viewmodel.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_slider.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget volumeOverallVolume({
  required BuildContext context,
  required VolumeState state,
  required VolumeViewModel viewModel,
}) {
  return Padding(
    padding: AppPadding.xs,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSpacing.s),

        Text(
          tr(context, 'overall_volume'),
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal),
        ),

        const SizedBox(height: AppSpacing.sm),

        volumeSlider(
          context: context,
          sliderValue: state.volume,
          onVolumeChanged: viewModel.setVolume,
          activeColor: AppColors.audioVolume,
          inActiveColor: AppColors.audioVolume.withValues(alpha: 0.2),
          volumePercentage: (state.volume * 100).round().toString(),
        ),
       
      ],
    ),
  );
}
