import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_volume_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/volume/volume_adj_sheet/volume_adj_sheet.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VolumeActionBar extends ConsumerWidget {
  final Color cardColor;
  final Color iconColor;

  const VolumeActionBar({
    super.key,
    required this.cardColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const volumeColor = AppColors.audioVolume;

    final volumeState = ref.watch(volumeViewModelProvider);
    final volumeViewModel = ref.read(volumeViewModelProvider.notifier);

    final disabledColor = iconColor.withValues(alpha: 0.45);

    final borderDisabled = AppThemeColors.languagePickerSheetBorderColor(
      context,
    ).withValues(alpha: 0.1);

    return Container(
      height: 85,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      decoration: BoxDecoration(color: cardColor),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.smPlus),
          Row(
            children: [
              const SizedBox(width: AppSpacing.xs),
          
              // Voice Adjustment
              Expanded(
                child: PrimaryButton(
                  text: tr(context, 'volume_adjustment'),
                  icon: Icons.volume_up_outlined,
                  iconSize: 17,
                  iconColor: volumeState.isVolumeChanged
                      ? disabledColor
                      : volumeColor,
                  backgroundColor: Colors.transparent,
                  height: 32,
                  borderRadius: AppRadius.xs,
                  iconTextGap: AppSpacing.s,
                  borderColor: volumeState.isVolumeChanged
                      ? disabledColor
                      : volumeColor,
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                    color: volumeState.isVolumeChanged
                        ? disabledColor
                        : volumeColor,
                  ),
                  onPressed: volumeState.isVolumeChanged
                      ? () {
                          if (!context.mounted) return;
                          AppSoundService.play(AppSound.notification);
                          AppStatusBanner.show(
                            context: context,
                            message: tr(
                              context,
                              'save_change_before_another_processing',
                            ),
                            icon: Icons.volume_off_outlined,
                            position: AppStatusBannerPosition.top,
                          );
                        }
                      : () {
                          HapticUtils.tap();
                          FocusManager.instance.primaryFocus?.unfocus();
          
                          showAppBottomSheet(
                            context: context,
                            isDismissible: false,
                            enableDrag: false,
                            child: PopScope(
                              onPopInvokedWithResult: (didPop, result) {
                                if (didPop) {
                                  final currentState = ref.read(
                                    volumeViewModelProvider,
                                  );
                                  if (!currentState.isVolumeChanged) {
                                    ref
                                        .read(volumeViewModelProvider.notifier)
                                        .reset();
                                  }
                                }
                              },
                              child: const SizedBox(
                                height: 420,
                                child: VolumeAdjustmentSheet(),
                              ),
                            ),
                          );
                        },
                ),
              ),
          
              const SizedBox(width: AppSpacing.md),
          
              // Restore
              Expanded(
                child: PrimaryButton(
                  text: tr(context, 'restore'),
                  icon: Icons.reply,
                  iconSize: 17,
                  iconColor: volumeState.isVolumeChanged
                      ? volumeColor
                      : disabledColor,
                  backgroundColor: Colors.transparent,
                  height: 32,
                  borderRadius: AppRadius.xs,
                  iconTextGap: AppSpacing.s,
                  borderColor: volumeState.isVolumeChanged
                      ? volumeColor
                      : borderDisabled,
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                    color: volumeState.isVolumeChanged
                        ? volumeColor
                        : disabledColor,
                  ),
                  onPressed:
                      !volumeState.isVolumeChanged || volumeState.isProcessing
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
                          await volumeViewModel.restore();
                        },
                ),
              ),
          
              const SizedBox(width: AppSpacing.xs),
            ],
          ),
            const SizedBox(height: AppSpacing.smPlus),

          Text(
            tr(context, 'volume_info'),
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
}
