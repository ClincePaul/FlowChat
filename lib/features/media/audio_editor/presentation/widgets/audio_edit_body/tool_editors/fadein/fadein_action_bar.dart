import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_fadein_provider.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FadeInActionBar extends ConsumerWidget {
  final Color cardColor;
  final Color iconColor;

  const FadeInActionBar({
    super.key,
    required this.cardColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fadeInState = ref.watch(fadeInViewModelProvider);
    final fadeInViewModel = ref.read(fadeInViewModelProvider.notifier);
    const fadeInColor = AppColors.audioFadeIN;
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
                  text: tr(context, 'fade_in'),
                  icon: Icons.trending_up_rounded,
                  iconSize: 17,
                  iconColor: fadeInState.isFaded
                      ? iconColor.withValues(alpha: 0.45)
                      : fadeInColor,
                  backgroundColor: Colors.transparent,
                  height: 32,
                  borderRadius: AppRadius.xs,
                  iconTextGap: AppSpacing.s,
                  borderColor: fadeInState.isFaded
                      ? AppThemeColors.borderColor(
                          context,
                        ).withValues(alpha: 0.1)
                      : fadeInColor,
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                    color: fadeInState.isFaded
                        ? iconColor.withValues(alpha: 0.45)
                        : fadeInColor,
                  ),
                  onPressed: fadeInState.isFaded || fadeInState.isProcessing
                      ? () {
                          if (!context.mounted) return;
                          AppSoundService.play(AppSound.notification);
                          AppStatusBanner.show(
                            context: context,
                            message: tr(
                              context,
                              'save_change_before_another_processing',
                            ),
                            icon: Icons.trending_up_outlined,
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
                            await fadeInViewModel.fadeIn();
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
                  iconColor: fadeInState.isFaded
                      ? Colors.blue
                      : iconColor.withValues(alpha: 0.45),
                  backgroundColor: Colors.transparent,
                  height: 32,
                  borderRadius: AppRadius.xs,
                  iconTextGap: AppSpacing.s,
                  borderColor: fadeInState.isFaded
                      ? Colors.blue
                      : AppThemeColors.languagePickerSheetBorderColor(
                          context,
                        ).withValues(alpha: 0.1),
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                    color: fadeInState.isFaded
                        ? Colors.blue
                        : iconColor.withValues(alpha: 0.45),
                  ),
                  onPressed: !fadeInState.isFaded || fadeInState.isProcessing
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
                          fadeInViewModel.restore();
                        },
                ),
              ),
          
              const SizedBox(width: AppSpacing.xs),
            ],
          ),

            const SizedBox(height: AppSpacing.smPlus),

          Text(
            tr(context, 'fadein_info'),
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
