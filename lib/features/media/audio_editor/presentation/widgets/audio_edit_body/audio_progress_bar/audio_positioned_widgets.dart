import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/time_line.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';

Widget baseContainer() {
  return Positioned(
    left: 0,
    right: 0,
    top: 5,
    child: Container(
      height: 45,
      decoration: BoxDecoration(
        color: AppColors.selection.withValues(alpha: 0.15),
      ),
    ),
  );
}

Widget progressBarContainer({
  required double trackwidth,
  required double progress,
}) {
  return Positioned(
    left: 0,
    top: 5,
    width: trackwidth * progress,
    child: Container(
      height: 45,
      decoration: BoxDecoration(
        color: AppColors.selection.withValues(alpha: 0.45),
      ),
    ),
  );
}

Widget cursorLine({required double trackwidth, required double progress}) {
  return Positioned(
    left: (trackwidth * progress).clamp(0.0, trackwidth - 2),
    top: -4,
    child: Container(
      width: 2,
      height: 65,
      decoration: BoxDecoration(
        color: AppColors.selection,
        borderRadius: BorderRadius.circular(AppRadius.xxs),
      ),
    ),
  );
}

Widget playHeadCircle({required double trackwidth, required double progress}) {
  return Positioned(
    left: ((trackwidth * progress) - 7).clamp(0.0, trackwidth - 14),
    top: -12,
    child: Container(
      width: 15,
      height: 15,
      decoration: const BoxDecoration(
        color: AppColors.selection,
        shape: BoxShape.circle,
      ),
    ),
  );
}

Widget timeLineDivider() {
  return const Positioned(
    left: 0,
    right: 0,
    bottom: 28,
    child: Divider(thickness: 1),
  );
}

Widget timeLineRuler({required Color iconColor, required Duration duration}) {
  return Positioned(
    left: 0,
    right: 0,
    bottom: 5,
    child: AudioTimelineRuler(duration: duration, iconColor: iconColor),
  );
}
