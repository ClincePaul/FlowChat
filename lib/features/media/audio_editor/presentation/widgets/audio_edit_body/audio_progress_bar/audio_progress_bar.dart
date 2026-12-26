import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_cut_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_fadein_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_fadeout_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_mute_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_progressbar_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_reverse_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_speed_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_trim_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_volume_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_edit_tool_type.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_coordinator.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_progress_bar/audio_playback_controls.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_progress_bar/audio_positioned_widgets.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_progress_bar/audio_tool_range_indicator.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/audio_progress_bar/timeline_duration_start_and_end.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/cut/cut_editor.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/fadein/fadein_editor.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/fadeout/fadeout_editor.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/mute/mute_editor.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/reverse/reverse_editor.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/speed/speed_editor.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/trim/trim_editor.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_editor.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AudioPlayerProgressBar extends ConsumerWidget {
  final Duration position;
  final Duration duration;
  final bool isPlaying;
  final Color cardColor;
  final Color iconColor;
  final Color screenBgColor;
  final VoidCallback onPlayPause;
  final VoidCallback onSeekBackward;
  final VoidCallback onSeekForward;
  final ValueChanged<Duration> onSeek;
  final String? selectedToolId;

  const AudioPlayerProgressBar({
    super.key,
    required this.position,
    required this.duration,
    required this.isPlaying,
    required this.cardColor,
    required this.iconColor,
    required this.screenBgColor,
    required this.onPlayPause,
    required this.onSeekBackward,
    required this.onSeekForward,
    required this.onSeek,
    required this.selectedToolId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final progressBarState = ref.watch(audioProgressBarViewModelProvider);
    final viewModel = ref.read(audioProgressBarViewModelProvider.notifier);
    final audioEditorState = ref.watch(audioEditorViewModelProvider);
    final muteState = ref.watch(muteViewModelProvider);
    final speedState = ref.watch(speedViewModelProvider);
    final fadeinState = ref.watch(fadeInViewModelProvider);
    final fadeoutState = ref.watch(fadeOutViewModelProvider);
    final volumeState = ref.watch(volumeViewModelProvider);
    final reverseState = ref.watch(reverseViewModelProvider);
    final trimState = ref.watch(trimViewModelProvider);
    final cutState = ref.watch(cutViewModelProvider);

    final effectivePosition = progressBarState.isDragging
        ? (progressBarState.dragPosition ?? position)
        : position;
    final progress = duration.inMilliseconds > 0
        ? (effectivePosition.inMilliseconds / duration.inMilliseconds).clamp(
            0.0,
            1.0,
          )
        : 0.0;
    final shouldBlockTimeline = AudioEditorCoordinator.isCurrentToolApplied(
      ref,
    );
    final selectedTool = selectedToolId?.audioEditToolType;
    return Container(
      width: double.infinity,
      height: 215,
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.s,
        AppSpacing.s,
        AppSpacing.s,
        AppSpacing.sm,
      ),
      decoration: BoxDecoration(color: cardColor),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.mdPlus),
          Expanded(
            child: Column(
              children: [
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final trackWidth = constraints.maxWidth;
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTapDown: shouldBlockTimeline
                            ? null
                            : (details) {
                                final newPosition = viewModel.handleTap(
                                  dx: details.localPosition.dx,
                                  trackWidth: trackWidth,
                                  duration: duration,
                                );
                                if (newPosition != null) {
                                  onSeek(newPosition);
                                }
                                Future.delayed(
                                  const Duration(milliseconds: 100),
                                  () {
                                    viewModel.clearTemporaryPosition();
                                  },
                                );
                              },
                        onHorizontalDragStart: shouldBlockTimeline
                            ? null
                            : (details) {
                                viewModel.startDrag(
                                  dx: details.localPosition.dx,
                                  trackWidth: trackWidth,
                                  duration: duration,
                                );
                              },
                        onHorizontalDragUpdate: shouldBlockTimeline
                            ? null
                            : (details) {
                                viewModel.updateDrag(
                                  dx: details.localPosition.dx,
                                  trackWidth: trackWidth,
                                  duration: duration,
                                );
                              },
                        onHorizontalDragEnd: shouldBlockTimeline
                            ? null
                            : (_) {
                                final finalPosition = viewModel.endDrag();
                                if (finalPosition != null) {
                                  onSeek(finalPosition);
                                }
                              },
                        onHorizontalDragCancel: shouldBlockTimeline
                            ? null
                            : () {
                                viewModel.clearDragPosition();
                              },
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            baseContainer(),
                            progressBarContainer(
                              progress: progress,
                              trackwidth: trackWidth,
                            ),
                            if (selectedTool == AudioEditToolType.trim &&
                                !trimState.isTrimmed)
                              TrimEditor(duration: duration),
                            if (selectedTool == AudioEditToolType.cut &&
                                !cutState.isCut)
                              CutEditor(duration: duration),
                            if (selectedTool == AudioEditToolType.reverse &&
                                !reverseState.isReversed)
                              ReverseEditor(duration: duration),
                            if (selectedTool == AudioEditToolType.volume &&
                                !volumeState.isVolumeChanged)
                              VolumeEditor(duration: duration),
                            if (selectedTool == AudioEditToolType.fadeIn &&
                                !fadeinState.isFaded)
                              FadeInEditor(duration: duration),
                            if (selectedTool == AudioEditToolType.fadeOut &&
                                !fadeoutState.isFaded)
                              FadeOutEditor(duration: duration),
                            if (selectedTool == AudioEditToolType.speed &&
                                !speedState.isSpeedChanged)
                              SpeedEditor(duration: duration),
                            if (selectedTool == AudioEditToolType.mute &&
                                !muteState.isMuted)
                              MuteEditor(duration: duration),
                            if (audioEditorState.activeToolRange != null)
                              AudioToolRangeIndicator(
                                duration: duration,
                                start: audioEditorState.activeToolRange!.start,
                                end: audioEditorState.activeToolRange!.end,
                                toolType:
                                    audioEditorState.activeToolRange!.toolType,
                              ),
                            cursorLine(
                              progress: progress,
                              trackwidth: trackWidth,
                            ),
                            playHeadCircle(
                              progress: progress,
                              trackwidth: trackWidth,
                            ),
                            timeLineDivider(),
                            timeLineRuler(
                              duration: duration,
                              iconColor: iconColor,
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                timelineStartEndDuration(
                  context: context,
                  effectivePosition: effectivePosition,
                  endDuration: duration,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          audioPlayBackControllers(
            iconColor: iconColor,
            isPlaying: isPlaying,
            onrewindClicked: () {
              viewModel.clearDragPosition();
              onSeekBackward();
            },
            onPlayAndPause: () {
              viewModel.clearDragPosition();
              onPlayPause();
            },
            onFastForwardClicked: () {
              viewModel.clearDragPosition();
              onSeekForward();
            },
            isLooping: audioEditorState.isLooping,
            onLoopToggle: () => ref.read(audioEditorViewModelProvider.notifier).toggleLoop(),
            context: context,
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
      ),
    );
  }
}
