import 'package:flowchat/features/media/audio_editor/data/models/audio_edit_tool_model.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flutter/material.dart';

class AudioEditToolsLocalDataSource {
  AudioEditToolsLocalDataSource();
  List<AudioEditToolModel> getTools() {
    return const [
      AudioEditToolModel(
        id: 'trim',
        labelKey: 'audio_edit_tool_trim',
        icon: Icons.compress_rounded,
        description: 'trim_description',
        iconColor: AppColors.audioTrim,
      ),

      AudioEditToolModel(
        id: 'cut',
        labelKey: 'audio_edit_tool_cut',
        icon: Icons.content_cut_rounded,
        description: 'cut_description',
        iconColor: AppColors.audioCut,
      ),

      AudioEditToolModel(
        id: 'reverse',
        labelKey: 'audio_edit_tool_reverse',
        icon: Icons.swap_horiz_rounded,
        description: 'reverse_description',
        iconColor: AppColors.audioReverse,
      ),

      AudioEditToolModel(
        id: 'volume',
        labelKey: 'audio_edit_tool_volume',
        icon: Icons.volume_up_rounded,
        description: 'volume_description',
        iconColor: AppColors.audioVolume,
      ),

      AudioEditToolModel(
        id: 'fadein',
        labelKey: 'audio_edit_tool_fadein',
        icon: Icons.trending_up_rounded,
        description: 'fade_in_description',
        iconColor: AppColors.audioFadeIN,
      ),

      AudioEditToolModel(
        id: 'fadeout',
        labelKey: 'audio_edit_tool_fadeout',
        icon: Icons.trending_down_rounded,
        description: 'fade_out_description',
        iconColor: AppColors.audioFadeOut,
      ),

      AudioEditToolModel(
        id: 'speed',
        labelKey: 'audio_edit_tool_speed',
        icon: Icons.speed_rounded,
        description: 'speed_description',
        iconColor: AppColors.audioSpeed,
      ),

      AudioEditToolModel(
        id: 'mute',
        labelKey: 'audio_edit_tool_mute',
        icon: Icons.volume_off_rounded,
        description: 'mute_description',
        iconColor: AppColors.muteAudio,
      ),

      AudioEditToolModel(
        id: 'merge',
        labelKey: 'audio_edit_tool_merge',
        icon: Icons.join_inner_outlined,
        description: 'merge_description',
        iconColor: AppColors.audiomerge,
      ),
    ];
  }
}
