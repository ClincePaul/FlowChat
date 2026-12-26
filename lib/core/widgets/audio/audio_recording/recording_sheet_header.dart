import 'package:flowchat/core/utils/formatters/time_duration_formater.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/blink/blink_any_widget.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/buttons/shape_button.dart';
import 'package:flowchat/core/widgets/buttons/shape_txt_button.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class AudioRecordingStatus extends StatefulWidget {
  final Duration duration;
  final bool isPaused;
  final Color themeColor;
  final VoidCallback onDeleteClicked;
  final VoidCallback oResumePauseClicked;

  const AudioRecordingStatus({
    super.key,
    required this.duration,
    required this.isPaused,
    required this.themeColor,
    required this.onDeleteClicked,
    required this.oResumePauseClicked,
  });

  @override
  State<AudioRecordingStatus> createState() => _AudioRecordingStatusState();
}

class _AudioRecordingStatusState extends State<AudioRecordingStatus> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusColor = widget.isPaused ? Colors.orange : AppColors.audio;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        widget.isPaused
            ? Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xxs),
                child: AppIconButton(
                  icon: Icons.stop_rounded,
                  onTap: () {},
                  size: AppIconSize.iconMd,
                  color: statusColor,
                  containerSize: 22,
                ),
              )
            : BlinkingWidget(
                child: Padding(
                  padding: const EdgeInsets.only(top: AppSpacing.xxs),
                  child: AppIconButton(
                    icon: Icons.settings_voice,
                    onTap: () {},
                    size: AppIconSize.iconSm,
                    color: statusColor,
                    containerSize: 22,
                  ),
                ),
              ),
        const SizedBox(width: AppSpacing.xxs),

        Text(
          formatDuration(widget.duration),
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.normal,
            fontSize: 15,
          ),
        ),

        const SizedBox(width: AppSpacing.s),

        Padding(
          padding: const EdgeInsets.only(top: AppSpacing.xs),
          child: shapeTxtButton(
            context: context,
            isSelected: false,
            txt: widget.isPaused ? tr(context, 'paused') : tr(context, 'rec'),
            txtBgColor: widget.isPaused
                ? Colors.orange.withValues(alpha: 0.10)
                : AppColors.audio.withValues(alpha: 0.10),
            textStyle: theme.textTheme.bodySmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: statusColor,
              fontSize: 9,
              letterSpacing: 1.3,
            ),
            txtPadding: AppSpacing.xxs,
          ),
        ),

        const Spacer(),
        SizedBox(
          width: 85,
          height: 30,
          child: PrimaryButton(
            borderRadius: AppRadius.xs,
            text: widget.isPaused
                ? tr(context, 'resume')
                : tr(context, 'pause'),
            backgroundColor: Colors.blue.withValues(alpha: 0.07),
            textStyle: Theme.of(
              context,
            ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.normal),
            icon: widget.isPaused
                ? Icons.play_arrow_rounded
                : Icons.pause_rounded,
            iconColor: widget.themeColor,
            onPressed: () {
              widget.oResumePauseClicked();
            },
          ),
        ),
        const SizedBox(width: AppSpacing.smPlus),
        shapeButton(
          context,
          Icons.delete,
          isSelected: false,
          borderRadius: AppRadius.xs,
          onTap: () {
            widget.onDeleteClicked();
          },
          size: AppIconSize.iconLg,
          iconColorValue: AppColors.remove,
          iconPadding: AppSpacing.s - 1,
          buttonColorValue: AppColors.remove.withValues(alpha: 0.15),
        ),
        const SizedBox(width: AppSpacing.xxs),
      ],
    );
  }
}
