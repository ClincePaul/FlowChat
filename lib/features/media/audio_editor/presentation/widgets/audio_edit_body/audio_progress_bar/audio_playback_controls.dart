import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

Widget audioPlayBackControllers({
  required VoidCallback onFastForwardClicked,
  required VoidCallback onrewindClicked,
  required VoidCallback onPlayAndPause,
  required Color iconColor,
  required bool isPlaying,
  required bool isLooping,
  required VoidCallback onLoopToggle,
  required BuildContext context,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      const SizedBox(width: 75),

      const SizedBox(width: AppSpacing.smPlus),
      // Rewind
      AppIconButton(
        icon: Icons.fast_rewind_rounded,
        onTap: onrewindClicked,
        containerSize: 30,
        size: AppIconSize.iconxxxl,
        color: iconColor,
      ),

      const SizedBox(width: AppSpacing.smPlus),

      // Play / Pause
      Container(
        padding: AppPadding.xxs,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.selection,
        ),
        child: AppIconButton(
          icon: isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
          onTap: onPlayAndPause,
          containerSize: 42,
          size: AppIconSize.iconHugexXl,
          color: Colors.white,
        ),
      ),

      const SizedBox(width: AppSpacing.smPlus),

      // Fast forward
      AppIconButton(
        icon: Icons.fast_forward_rounded,
        onTap: onFastForwardClicked,
        containerSize: 30,
        size: AppIconSize.iconxxxl,
        color: iconColor,
      ),
      const SizedBox(width: AppSpacing.smPlus),
      SizedBox(
        width: 70,
        child: PrimaryButton(
          height: 28,
          text: tr(context,'loop'),
          onPressed: onLoopToggle,
          icon: isLooping ? Icons.repeat_one_rounded : Icons.repeat_rounded,
          textStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
            fontWeight: FontWeight.bold,
            color: AppColors.selection,
          ),
          iconSize: AppIconSize.iconLg,
          backgroundColor: AppColors.selection.withValues(
            alpha: isLooping ? 0.25 : 0.08,
          ),
          iconTextGap: AppSpacing.xs,
          iconColor: AppColors.selection,
        ),
      ),
    ],
  );
}
