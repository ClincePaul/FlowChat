  import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_viewmodel.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_adj_sheet/volume_slider_section.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget buildDynamics(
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
            title: tr(context, 'compression'),
            value: state.compressor,
            percentage: (state.compressor * 100).round(),
            onChanged: viewModel.setCompressor,
          ),

          const SizedBox(height: AppSpacing.lgPlus),

          volumeSliderSection(
            context: context,
            title: tr(context, 'bass'),
            value: state.bass,
            percentage: (state.bass * 100).round(),
            onChanged: viewModel.setBass,
          ),

          const SizedBox(height: AppSpacing.lgPlus),

          volumeSliderSection(
           context: context,
            title: tr(context, 'treble'),
            value: state.treble,
            percentage: (state.treble * 100).round(),
            onChanged: viewModel.setTreble,
          ),
        ],
      ),
    );
  }
