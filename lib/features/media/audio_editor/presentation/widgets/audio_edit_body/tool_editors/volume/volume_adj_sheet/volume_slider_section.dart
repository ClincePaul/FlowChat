import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_slider.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget volumeSliderSection({
  required BuildContext context,
  required String title,
  required double value,
  required int percentage,
  required ValueChanged<double> onChanged,
  double min = 0.0,
  double max = 1.0,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: Theme.of(
          context,
        ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.normal),
      ),

      const SizedBox(height: AppSpacing.xs),

      volumeSlider(
        context: context,
        sliderValue: value.clamp(min, max).toDouble(),
        onVolumeChanged: onChanged,
        activeColor: AppColors.audioVolume,
        inActiveColor: AppColors.audioVolume.withValues(alpha: 0.2),
        volumePercentage: '$percentage',
      ),
    ],
  );
}
