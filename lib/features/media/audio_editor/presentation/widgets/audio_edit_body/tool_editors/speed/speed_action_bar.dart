import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_speed_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/speed/speed_viewmodel.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SpeedActionBar extends ConsumerWidget {
  final Color cardColor;
  final Color iconColor;

  const SpeedActionBar({
    super.key,
    required this.cardColor,
    required this.iconColor,
  });
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final speedState = ref.watch(speedViewModelProvider);
    final speedViewModel = ref.read(speedViewModelProvider.notifier);

    final isProcessing = speedState.isProcessing;
    final hasSpeedChange = speedState.isSpeedChanged;

    return Container(
      height: 118,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.s),
      decoration: BoxDecoration(color: cardColor),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.smPlus),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: [

                _speedButton(
                  context: context,
                  label: '-4x',
                  activeColor: AppColors.audioSpeedSlow,
                  enabled: !hasSpeedChange && !isProcessing,
                  onPressed: () => _applySpeed(
                    context: context,
                    speedViewModel: speedViewModel,
                    speed: 0.25,
                  ),
                  onDisabled: () {
                    _showRestoreMessage(context);
                  },
                ),
                const SizedBox(width: AppSpacing.sm),
                _speedButton(
                  context: context,
                  label: '-3x',
                  activeColor: AppColors.audioSpeedSlow,
                  enabled: !hasSpeedChange && !isProcessing,
                  onPressed: () => _applySpeed(
                    context: context,
                    speedViewModel: speedViewModel,
                    speed: 1 / 3,
                  ),
                  onDisabled: () {
                    _showRestoreMessage(context);
                  },
                ),

                const SizedBox(width: AppSpacing.sm),

                _speedButton(
                  context: context,
                  label: '-2x',
                  activeColor: AppColors.audioSpeedSlow,
                  enabled: !hasSpeedChange && !isProcessing,
                  onPressed: () => _applySpeed(
                    context: context,
                    speedViewModel: speedViewModel,
                    speed: 0.5,
                  ),
                  onDisabled: () {
                    _showRestoreMessage(context);
                  },
                ),

                const SizedBox(width: AppSpacing.sm),

                _speedButton(
                  context: context,
                  label: '1x',
                  enabled: !hasSpeedChange && !isProcessing,
                  activeColor: AppColors.selection,
                  onPressed: () => _applySpeed(
                    context: context,
                    speedViewModel: speedViewModel,
                    speed: 1.0,
                  ),
                  onDisabled: () {
                    _showRestoreMessage(context);
                  },
                ),

                const SizedBox(width: AppSpacing.sm),

                _speedButton(
                  context: context,
                  label: '2x',
                  activeColor: AppColors.audioSpeed,
                  enabled: !hasSpeedChange && !isProcessing,
                  onPressed: () => _applySpeed(
                    context: context,
                    speedViewModel: speedViewModel,
                    speed: 2.0,
                  ),
                  onDisabled: () {
                    _showRestoreMessage(context);
                  },
                ),

                const SizedBox(width: AppSpacing.sm),

                _speedButton(
                  context: context,
                  label: '3x',
                  activeColor: AppColors.audioSpeed,
                  enabled: !hasSpeedChange && !isProcessing,
                  onPressed: () => _applySpeed(
                    context: context,
                    speedViewModel: speedViewModel,
                    speed: 3.0,
                  ),
                  onDisabled: () {
                    _showRestoreMessage(context);
                  },
                ),

                const SizedBox(width: AppSpacing.sm),

                _speedButton(
                  context: context,
                  label: '4x',
                  activeColor: AppColors.audioSpeed,
                  enabled: !hasSpeedChange && !isProcessing,
                  onPressed: () => _applySpeed(
                    context: context,
                    speedViewModel: speedViewModel,
                    speed: 4.0,
                  ),
                  onDisabled: () {
                    _showRestoreMessage(context);
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.smPlus),

          SizedBox(
            child: _restoreButton(
              context: context,
              speedViewModel: speedViewModel,
              hasSpeedChange: hasSpeedChange,
              isProcessing: isProcessing,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            tr(context, 'speed_info'),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.normal,
              fontSize: 9.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _speedButton({
    required BuildContext context,
    required String label,
    required bool enabled,
    required VoidCallback onPressed,
    required VoidCallback onDisabled,
    required Color activeColor,
  }) {
    final disabledColor = iconColor.withValues(alpha: 0.45);

    return SizedBox(
      width: 58,
      child: PrimaryButton(
        text: label,
        icon: Icons.speed_rounded,
        iconSize: 16,
        iconColor: enabled ? activeColor : disabledColor,
        backgroundColor: Colors.transparent,
        height: 28,
        borderRadius: AppRadius.xxs,
        iconTextGap: AppSpacing.xs,
        borderColor: enabled
            ? activeColor
            : AppThemeColors.languagePickerSheetBorderColor(
                context,
              ).withValues(alpha: 0.1),
        textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
          fontWeight: FontWeight.normal,
          color: enabled ? activeColor : disabledColor,
        ),
        onPressed: enabled ? onPressed : onDisabled,
      ),
    );
  }

  Widget _restoreButton({
    required BuildContext context,
    required SpeedViewModel speedViewModel,
    required bool hasSpeedChange,
    required bool isProcessing,
  }) {
    return PrimaryButton(
      text: tr(context, 'restore'),
      icon: Icons.reply,
      iconSize: 17,
      iconColor: hasSpeedChange
          ? Colors.blue
          : iconColor.withValues(alpha: 0.55),
      backgroundColor: Colors.transparent,
      height: 32,
      borderRadius: AppRadius.xs,
      iconTextGap: AppSpacing.s,
      borderColor: hasSpeedChange
          ? Colors.blue
          : AppThemeColors.languagePickerSheetBorderColor(
              context,
            ).withValues(alpha: 0.2),
      textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
        fontWeight: FontWeight.normal,
        color: hasSpeedChange ? Colors.blue : iconColor.withValues(alpha: 0.55),
      ),
      onPressed: !hasSpeedChange || isProcessing
          ? () {
              if (!context.mounted) return;
              AppSoundService.play(AppSound.notification);
              AppStatusBanner.show(
                context: context,
                message: tr(context, 'no_changes_to_restore'),
                icon: Icons.reply_outlined,
                position: AppStatusBannerPosition.top,
              );
            }
          : () async {
              if (!context.mounted) return;
              HapticUtils.tap();
              await speedViewModel.restore();
            },
    );
  }

  void _showRestoreMessage(BuildContext context) {
    if (!context.mounted) return;
   AppSoundService.play(AppSound.notification);
    AppStatusBanner.show(
      context: context,
      message: tr(context, 'save_change_before_another_processing'),
      icon: Icons.speed_outlined,
      position: AppStatusBannerPosition.top,
    );
  }

  Future<void> _applySpeed({
    required BuildContext context,
    required SpeedViewModel speedViewModel,
    required double speed,
  }) async {
    if (!context.mounted) return;
    HapticUtils.tap();
    BuildContext? loaderContext;
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: AppColors.loadingBarrierColor.withValues(alpha: 0.07),
      builder: (ctx) {
        loaderContext = ctx;
        return const AppLoadingDialog();
      },
    );
    try {
      await speedViewModel.changeSpeed(speed);
    } finally {
      if (loaderContext != null && loaderContext!.mounted) {
        Navigator.of(loaderContext!).pop();
      }
    }
  }
}
