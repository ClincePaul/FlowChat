import 'package:flowchat/core/models/media/media_pick_option.dart';
import 'package:flowchat/core/services/media/media_service.dart';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/permission/audio_recording_permission_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/buttons/primary_button.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_merge_provider.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/merge/merge_audio_source_selector.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_body/tool_editors/merge/selected_merge_audio.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

class MergeActionBar extends ConsumerWidget {
  final Color cardColor;
  final Color iconColor;

  const MergeActionBar({
    super.key,
    required this.cardColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mergeState = ref.watch(mergeViewModelProvider);
    final mergeViewModel = ref.read(mergeViewModelProvider.notifier);
    const mergeColor = AppColors.audiomerge;
    final canMerge =
        mergeState.hasAudio && !mergeState.isMerged && !mergeState.isProcessing;
    final canRestore = mergeState.isMerged && !mergeState.isProcessing;
   final audioEditorViewModel = ref.read(
  audioEditorViewModelProvider.notifier,
);
    return Container(
      height: 120,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xs),
      decoration: BoxDecoration(color: cardColor),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.smPlus),
          if (!mergeState.isAudioPicked)
            MergeAudioSourceSelector(
              cardColor: cardColor,
              iconColor: iconColor,
              onChooseAudio: () async {
                await audioEditorViewModel.pausePlayer();
                final mediaService = MediaService(ImagePicker());
                final file = await mediaService.pickFromFileSystem(
                  type: MediaPickType.audio,
                );
                if (file == null) {
                  return;
                }
                final fileName = file.uri.pathSegments.last;
                mergeViewModel.setAudioPicked(
                  filePath: file.path,
                  fileName: fileName,
                );
              },
              onRecordAudio: () async{
                await audioEditorViewModel.pausePlayer();
                
                 if (!context.mounted) return;
                showAudioRecordingSheet(
                  context,
                  onSend: (file) {
                    mergeViewModel.setAudioPicked(
                      filePath: file.path,
                      fileName: file.uri.pathSegments.last,
                    );
                  },
                );
              },
            ),

          if (mergeState.isAudioPicked)
            SelectedMergeAudio(cardColor: cardColor),

          const SizedBox(height: AppSpacing.md),

          Row(
            children: [
              const SizedBox(width: AppSpacing.xs),
              Expanded(
                child: PrimaryButton(
                  text: tr(context, 'start_merge'),
                  icon: Icons.vertical_align_top_rounded,
                  iconSize: 17,
                  iconColor: canMerge
                      ? mergeColor
                      : iconColor.withValues(alpha: 0.45),
                  backgroundColor: Colors.transparent,
                  height: 32,
                  borderRadius: AppRadius.xs,
                  iconTextGap: AppSpacing.s,
                  borderColor: canMerge
                      ? mergeColor
                      : AppThemeColors.languagePickerSheetBorderColor(
                          context,
                        ).withValues(alpha: 0.1),
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                    color: canMerge
                        ? mergeColor
                        : iconColor.withValues(alpha: 0.45),
                  ),
                  onPressed: canMerge
                      ? () async {
                          if (!context.mounted) return;
                          HapticUtils.tap();
                          BuildContext? loaderContext;
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            barrierColor: AppColors.loadingBarrierColor
                                .withValues(alpha: 0.07),
                            builder: (ctx) {
                              loaderContext = ctx;
                              return const AppLoadingDialog();
                            },
                          );

                          try {
                            await mergeViewModel.mergeAtStart();
                          } finally {
                            if (loaderContext != null &&
                                loaderContext!.mounted) {
                              Navigator.of(loaderContext!).pop();
                            }
                          }
                        }
                      : () {
                          if (!context.mounted) return;
                           AppSoundService.play(AppSound.notification);
                          AppStatusBanner.show(
                            context: context,
                            message: mergeState.isMerged
                                ? tr(
                                    context,
                                    'save_change_before_another_processing',
                                  )
                                : tr(context, 'select_audio_to_merge_on_start'),
                            icon: Icons.vertical_align_top_rounded,
                            position: AppStatusBannerPosition.top,
                          );
                        },
                ),
              ),

              const SizedBox(width: AppSpacing.sm),

              // --------------------------------------------------
              // END MERGE
              // --------------------------------------------------
              Expanded(
                child: PrimaryButton(
                  text: tr(context, 'end_merge'),
                  icon: Icons.vertical_align_bottom_rounded,
                  iconSize: 17,
                  iconColor: canMerge
                      ? mergeColor
                      : iconColor.withValues(alpha: 0.45),
                  backgroundColor: Colors.transparent,
                  height: 32,
                  borderRadius: AppRadius.xs,
                  iconTextGap: AppSpacing.s,
                  borderColor: canMerge
                      ? mergeColor
                      : AppThemeColors.languagePickerSheetBorderColor(
                          context,
                        ).withValues(alpha: 0.1),
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                    color: canMerge
                        ? mergeColor
                        : iconColor.withValues(alpha: 0.45),
                  ),
                  onPressed: canMerge
                      ? () async {
                          if (!context.mounted) return;

                          HapticUtils.tap();

                          BuildContext? loaderContext;

                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            barrierColor: AppColors.loadingBarrierColor
                                .withValues(alpha: 0.07),
                            builder: (ctx) {
                              loaderContext = ctx;
                              return const AppLoadingDialog();
                            },
                          );

                          try {
                            await mergeViewModel.mergeAtEnd();
                          } finally {
                            if (loaderContext != null &&
                                loaderContext!.mounted) {
                              Navigator.of(loaderContext!).pop();
                            }
                          }
                        }
                      : () {
                          if (!context.mounted) return;
                         AppSoundService.play(AppSound.notification);
                          AppStatusBanner.show(
                            context: context,
                            message: mergeState.isMerged
                                ? tr(
                                    context,
                                    'save_change_before_another_processing',
                                  )
                                : tr(context, 'select_audio_to_merge_at_end'),
                            icon: Icons.vertical_align_bottom_rounded,
                            position: AppStatusBannerPosition.top,
                          );
                        },
                ),
              ),

              const SizedBox(width: AppSpacing.sm),

              // --------------------------------------------------
              // RESTORE
              // --------------------------------------------------
              Expanded(
                child: PrimaryButton(
                  text: tr(context, 'restore'),
                  icon: Icons.reply,
                  iconSize: 17,
                  iconColor: canRestore
                      ? Colors.blue
                      : iconColor.withValues(alpha: 0.45),
                  backgroundColor: Colors.transparent,
                  height: 32,
                  borderRadius: AppRadius.xs,
                  iconTextGap: AppSpacing.s,
                  borderColor: canRestore
                      ? Colors.blue
                      : AppThemeColors.languagePickerSheetBorderColor(
                          context,
                        ).withValues(alpha: 0.1),
                  textStyle: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    fontWeight: FontWeight.normal,
                    color: canRestore
                        ? Colors.blue
                        : iconColor.withValues(alpha: 0.45),
                  ),
                  onPressed: canRestore
                      ? () {
                          HapticUtils.tap();
                          mergeViewModel.restore();
                        }
                      : () {
                          if (!context.mounted) return;
                          AppSoundService.play(AppSound.notification);
                          AppStatusBanner.show(
                            context: context,
                            message: tr(context, 'no_changes_to_restore'),
                            icon: Icons.reply_outlined,
                            position: AppStatusBannerPosition.top,
                          );
                        },
                ),
              ),

              const SizedBox(width: AppSpacing.xs),
            ],
          ),
        ],
      ),
    );
  }
}
