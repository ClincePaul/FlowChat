import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_edit_tool_type.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';

class AudioToolRangeIndicator extends StatelessWidget {
  final Duration duration;
  final Duration start;
  final Duration end;
  final AudioEditToolType toolType;

  const AudioToolRangeIndicator({
    super.key,
    required this.duration,
    required this.start,
    required this.end,
    required this.toolType,
  });

  @override
  Widget build(BuildContext context) {
    if (duration <= Duration.zero || end <= start) {
      return const SizedBox.shrink();
    }

    final totalMilliseconds = duration.inMilliseconds;

    // final startProgress = (start.inMilliseconds / totalMilliseconds).clamp(
    //   0.0,
    //   1.0,
    // );

    // final endProgress = (end.inMilliseconds / totalMilliseconds).clamp(
    //   0.0,
    //   1.0,
    // );
    final isFullRange =
    start <= Duration.zero &&
    end >= duration;

final startProgress = isFullRange
    ? 0.0
    : (start.inMilliseconds / totalMilliseconds).clamp(0.0, 1.0);

final endProgress = isFullRange
    ? 1.0
    : (end.inMilliseconds / totalMilliseconds).clamp(0.0, 1.0);

    final config = _configForTool(toolType);

    if (config == null) {
      return const SizedBox.shrink();
    }

    return Positioned.fill(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final trackWidth = constraints.maxWidth;

          final left = trackWidth * startProgress;
          final width = trackWidth * (endProgress - startProgress);

          if (width <= 0) {
            return const SizedBox.shrink();
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              Positioned(
                left: left,
                top: 5,
                width: width,
                height: 45,
                child: Container(
                  decoration: BoxDecoration(
                    color: config.color.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(AppRadius.xxs),
                  ),
                ),
              ),

              Positioned(
                left: left + 4,
                top: 7,
                child: Icon(config.icon, size: 15, color: config.color),
              ),
            ],
          );
        },
      ),
    );
  }

  _ToolIndicatorConfig? _configForTool(AudioEditToolType toolType) {
    switch (toolType) {
      case AudioEditToolType.mute:
        return const _ToolIndicatorConfig(
          color: AppColors.muteAudio,
          icon: Icons.volume_off_rounded,
        );

      case AudioEditToolType.volume:
        return const _ToolIndicatorConfig(
          color: Colors.blue,
          icon: Icons.volume_up_rounded,
        );

      case AudioEditToolType.speed:
        return const _ToolIndicatorConfig(
          color: AppColors.audioSpeed,
          icon: Icons.speed_rounded,
        );

      case AudioEditToolType.fadeIn:
        return const _ToolIndicatorConfig(
          color: AppColors.audioFadeIN,
          icon: Icons.trending_up_rounded,
        );

      case AudioEditToolType.fadeOut:
        return const _ToolIndicatorConfig(
          color: AppColors.audioFadeOut,
          icon: Icons.trending_down_rounded,
        );

      case AudioEditToolType.reverse:
        return const _ToolIndicatorConfig(
          color: AppColors.audioReverse,
          icon: Icons.swap_horiz_rounded,
        );

      case AudioEditToolType.trim:
        return const _ToolIndicatorConfig(
          color: AppColors.audioTrim,
          icon: Icons.compress_rounded,
        );
      case AudioEditToolType.cut:
        return const _ToolIndicatorConfig(
          color: AppColors.audioCut,
          icon: Icons.content_cut_rounded,
        );
      case AudioEditToolType.merge:
       return const _ToolIndicatorConfig(
          color: AppColors.audiomerge,
          icon: Icons.join_inner_outlined
        );
    }
  }
}

class _ToolIndicatorConfig {
  final Color color;
  final IconData icon;

  const _ToolIndicatorConfig({required this.color, required this.icon});
}
