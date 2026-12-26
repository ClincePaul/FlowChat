 import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_viewmodel.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_adj_sheet/volume_slider_section.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget buildStereo(
    BuildContext context, {
    required VolumeState state,
    required VolumeViewModel viewModel,
  }) {
    return Padding(
      padding: AppPadding.xs,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          volumeSliderSection(
            context: context,
            title: tr(context, 'left_volume'),
            value: state.leftVolume,
            percentage: (state.leftVolume * 100).round(),
            onChanged: viewModel.setLeftVolume,
          ),

          const SizedBox(height: AppSpacing.lgPlus),

          volumeSliderSection(
            context: context,
            title: tr(context, 'right_volume'),
            value: state.rightVolume,
            percentage: (state.rightVolume * 100).round(),
            onChanged: viewModel.setRightVolume,
          ),

          const SizedBox(height: AppSpacing.lgPlus),

          volumeSliderSection(
           context: context,
            title: tr(context, 'balance'),
            value: state.balance,
            percentage: ((state.balance - 0.5) * 200).round(),
            min: 0.0,
            max: 1.0,
            onChanged: viewModel.setBalance,
          ),

          const SizedBox(height: AppSpacing.lgPlus),

          volumeSliderSection(
            context: context,
            title: tr(context, 'stereo_width'),
            value: state.stereoWidth,
            percentage: (state.stereoWidth * 100).round(),
            onChanged: viewModel.setStereoWidth,
          ),
        ],
      ),
    );
  }
