import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_trim_provider.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TrimActionBar extends ConsumerWidget {
  final Color cardColor;
  final Color iconColor;

  const TrimActionBar({
    super.key,
    required this.cardColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trimState = ref.watch(trimViewModelProvider);
    final trimViewModel = ref.read(trimViewModelProvider.notifier);
    const trimColor = AppColors.audioTrim; // swap for a dedicated trim color if you have one

    // Two distinct "can't apply" reasons need two distinct messages, so
    // this isn't a single isFaded-style bool — but for *styling* purposes
    // (dimmed vs active) they should look the same.
    final isBusyOrApplied = trimState.isTrimmed || trimState.isProcessing;
    final isDisabledLook = isBusyOrApplied || !trimState.hasRangeChanged;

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
          
              Expanded(
                child: PrimaryButton(
                  text: tr(context, 'trim'),
                  icon: Icons.content_cut_rounded,
                  iconSize: 17,
                  iconColor: isDisabledLook
                      ? iconColor.withValues(alpha: 0.45)
                      : trimColor,
                  backgroundColor: Colors.transparent,
                  height: 32,
                  borderRadius: AppRadius.xs,
                  iconTextGap: AppSpacing.s,
                  borderColor: isDisabledLook
                      ? AppThemeColors.languagePickerSheetBorderColor(
                          context,
                        ).withValues(alpha: 0.1)
                      : trimColor,
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                    color: isDisabledLook
                        ? iconColor.withValues(alpha: 0.45)
                        : trimColor,
                  ),
                  onPressed: isBusyOrApplied
                      ? () {
                          if (!context.mounted) return;
                           AppSoundService.play(AppSound.notification);
                          AppStatusBanner.show(
                            context: context,
                            message: tr(
                              context,
                              'save_change_before_another_processing',
                            ),
                            icon: Icons.content_cut_outlined,
                            position: AppStatusBannerPosition.top,
                          );
                        }
                      : !trimState.hasRangeChanged
                      ? () {
                          if (!context.mounted) return;
                          AppSoundService.play(AppSound.notification);
                          AppStatusBanner.show(
                            context: context,
                            message: tr(context, 'select_range_to_trim'),
                            icon: Icons.content_cut_outlined,
                            position: AppStatusBannerPosition.top,
                          );
                        }
                      : () async {
                          if (!context.mounted) return;
                          HapticUtils.tap();
                          BuildContext? loaderContext;
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            barrierColor: AppColors.loadingBarrierColor.withValues(
                              alpha: 0.07,
                            ),
                            builder: (ctx) {
                              loaderContext = ctx;
                              return const AppLoadingDialog();
                            },
                          );
          
                          try {
                            await trimViewModel.trim();
                          } finally {
                            if (loaderContext != null && loaderContext!.mounted) {
                              Navigator.of(loaderContext!).pop();
                            }
                          }
                        },
                ),
              ),
          
              const SizedBox(width: AppSpacing.md),
          
              Expanded(
                child: PrimaryButton(
                  text: tr(context, 'restore'),
                  icon: Icons.reply,
                  iconSize: 17,
                  iconColor: trimState.isTrimmed
                      ? Colors.blue
                      : iconColor.withValues(alpha: 0.45),
                  backgroundColor: Colors.transparent,
                  height: 32,
                  borderRadius: AppRadius.xs,
                  iconTextGap: AppSpacing.s,
                  borderColor: trimState.isTrimmed
                      ? Colors.blue
                      : AppThemeColors.languagePickerSheetBorderColor(
                          context,
                        ).withValues(alpha: 0.1),
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                    color: trimState.isTrimmed
                        ? Colors.blue
                        : iconColor.withValues(alpha: 0.45),
                  ),
                  onPressed: !trimState.isTrimmed || trimState.isProcessing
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
                      : () {
                          HapticUtils.tap();
                          trimViewModel.restore();
                        },
                ),
              ),
          
              const SizedBox(width: AppSpacing.xs),
            ],
          ),
         const SizedBox(height: AppSpacing.smPlus),
         Text(tr(context,'trim_info'),textAlign: TextAlign.center, style:Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.normal,
              fontSize: 9.3
            ),
            )
        ],
      ),
    );
  }
}