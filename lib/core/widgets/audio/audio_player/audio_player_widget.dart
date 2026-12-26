import 'package:flowchat/core/services/audio/audio_player_service.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/buttons/shape_txt_button.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_padding.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';

class VoiceMessagePlayer extends StatefulWidget {
  final String filePath;
  final bool autoPlay;
  final Color activeColor;
  final Color? inactiveColor;
  final Color? backgroundColor;
  final ValueChanged<Future<void> Function()>? onStopReady;

  const VoiceMessagePlayer({
    super.key,
    required this.filePath,
    this.autoPlay = true,
    this.activeColor = Colors.blue,
    this.inactiveColor,
    this.backgroundColor,
    this.onStopReady,
  });

  @override
  State<VoiceMessagePlayer> createState() => _VoiceMessagePlayerState();
}

class _VoiceMessagePlayerState extends State<VoiceMessagePlayer> {
  late final VoicePlayerService _service;

  @override
  void initState() {
    super.initState();
    _service = VoicePlayerService(autoPlay: widget.autoPlay);
    widget.onStopReady?.call(_service.stop);
    _service.init(widget.filePath, autoPlay: widget.autoPlay);
  }

  @override
  void dispose() {
    _service.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final buttonColor = AppThemeColors.imgInfoContainerColor(context);
    final iconColor = AppThemeColors.drawToolShapeIconColor(context);
    final textStyle = Theme.of(context)
        .textTheme
        .bodySmall
        ?.copyWith(fontWeight: FontWeight.normal);

    return ValueListenableBuilder<VoicePlayerState>(
      valueListenable: _service.state,
      builder: (context, s, _) {
        return Container(
          decoration: BoxDecoration(
            color: widget.backgroundColor ??
                AppColors.selection.withValues(alpha: 0.07),
            borderRadius: BorderRadius.circular(AppRadius.sm),
          ),
          padding: const EdgeInsets.all(AppSpacing.s),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppIconButton(
                icon: s.isPlaying
                    ? Icons.pause_rounded
                    : Icons.play_arrow_rounded,
                onTap: _service.togglePlayPause,
                containerSize: 30,
                size: AppIconSize.iconHugexl,
                color: iconColor,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 4,
                        activeTrackColor: widget.activeColor,
                        inactiveTrackColor: widget.inactiveColor ??
                            AppThemeColors.audioPlayerInActivelineColor(
                                context),
                        thumbColor: widget.activeColor,
                        overlayColor: widget.activeColor.withValues(alpha: 0.2),
                        thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 5),
                        overlayShape: const RoundSliderOverlayShape(
                            overlayRadius: 12),
                      ),
                      child: Slider(
                        min: 0,
                        max: s.maxMs,
                        value: s.currentMs,
                        onChangeStart: _service.seekStart,
                        onChanged: _service.seekUpdate,
                        onChangeEnd: _service.seekEnd,
                      ),
                    ),
                    Padding(
                      padding: AppPadding.horizontalmd,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            VoicePlayerService.format(
                                Duration(milliseconds: s.currentMs.toInt())),
                            style: textStyle,
                          ),
                          Text(VoicePlayerService.format(s.duration),
                              style: textStyle),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              shapeTxtButton(
                context: context,
                isSelected: false,
                txt: '${VoicePlayerService.speeds[s.speedIndex].toInt()}x',
                onTap: _service.cycleSpeed,
                txtBgColor: buttonColor,
                txtColor: iconColor,
                txtPadding: AppSpacing.sm,
                buttonHeight: 34,
              ),
            ],
          ),
        );
      },
    );
  }
}