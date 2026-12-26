import 'package:flowchat/core/widgets/animations/staggered_slide_up.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_edit_tool_type.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/cut/cut_action_bar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/fadein/fadein_action_bar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/fadeout/fadeout_action_bar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/merge/merge_action_bar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/mute/mute_action_bar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/reverse/reverse_action_bar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/speed/speed_action_bar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/trim/trim_action_bar.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_action_bar.dart';
import 'package:flowchat/theme/animations/app_motion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioToolOptionPlaceholder extends ConsumerWidget {
  final String? selectedToolId;
  final Duration duration;
  final Color cardColor;
  final Color iconColor;

  const AudioToolOptionPlaceholder({
    super.key,
    required this.selectedToolId,
    required this.duration,
    required this.cardColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final toolType = selectedToolId?.audioEditToolType;
    switch (toolType) {
      case AudioEditToolType.mute:
        return StaggeredSlideFade(
          key: const ValueKey('mute_action_bar'),
          delay: 2 * AppMotion.staggerUnit,
          child: MuteActionBar(cardColor: cardColor, iconColor: iconColor),
        );

      case AudioEditToolType.trim:
        return StaggeredSlideFade(
          key: const ValueKey('trim_action_bar'),
          delay: 2 * AppMotion.staggerUnit,
          child: TrimActionBar(cardColor: cardColor, iconColor: iconColor),
        );

      case AudioEditToolType.cut:
        return StaggeredSlideFade(
          key: const ValueKey('cut_action_bar'),
          delay: 2 * AppMotion.staggerUnit,
          child: CutActionBar(cardColor: cardColor, iconColor: iconColor),
        );

      case AudioEditToolType.reverse:
        return StaggeredSlideFade(
          key: const ValueKey('reverse_action_bar'),
          delay: 2 * AppMotion.staggerUnit,
          child: ReverseActionBar(cardColor: cardColor, iconColor: iconColor),
        );

      case AudioEditToolType.volume:
        return StaggeredSlideFade(
          key: const ValueKey('volume_action_bar'),
          delay: 2 * AppMotion.staggerUnit,
          child: VolumeActionBar(cardColor: cardColor, iconColor: iconColor),
        );

      case AudioEditToolType.fadeIn:
        return StaggeredSlideFade(
          key: const ValueKey('fadein_action_bar'),
          delay: 2 * AppMotion.staggerUnit,
          child: FadeInActionBar(cardColor: cardColor, iconColor: iconColor),
        );

      case AudioEditToolType.fadeOut:
        return StaggeredSlideFade(
          key: const ValueKey('fadeout_action_bar'),
          delay: 2 * AppMotion.staggerUnit,
          child: FadeOutActionBar(cardColor: cardColor, iconColor: iconColor),
        );

      case AudioEditToolType.speed:
        return StaggeredSlideFade(
          key: const ValueKey('speed_action_bar'),
          delay: 2 * AppMotion.staggerUnit,
          child: SpeedActionBar(cardColor: cardColor, iconColor: iconColor),
        );

      case AudioEditToolType.merge:
        return StaggeredSlideFade(
          key: const ValueKey('merge_action_bar'),
          delay: 2 * AppMotion.staggerUnit,
          child: MergeActionBar(cardColor: cardColor, iconColor: iconColor) 
          );

      default:
        return const SizedBox.shrink();
    }
  }
}
