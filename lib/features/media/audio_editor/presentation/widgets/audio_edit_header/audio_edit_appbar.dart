import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/save/save_file_locally.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/appbars/app_app_bar.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/drawer/drawer_action.dart';
import 'package:flowchat/core/widgets/drawer/drawer_item_mapper.dart';
import 'package:flowchat/core/widgets/drawer/show_drawer.dart';
import 'package:flowchat/core/widgets/loading/app_loading_dialog.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_coordinator.dart';
import 'package:flowchat/features/media/audio_editor/presentation/widgets/audio_edit_header/audio_editor_tutorial_sheet.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_editor_drawer_actions.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/shared/audio_info/utils/audio_file_actions_util.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AudioEditAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final Color backgroundColor;
  final VoidCallback onBack;
  final String? fileName;

  const AudioEditAppBar({
    super.key,
    required this.backgroundColor,
    required this.onBack,
    this.fileName,
  });

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Future<void> _handleSave(BuildContext context, WidgetRef ref) async {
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
      final audioEditorViewModel = ref.read(
        audioEditorViewModelProvider.notifier,
      );
      final saved = await audioEditorViewModel.saveAudio();
      await Future.delayed(const Duration(milliseconds: 100));
      if (!context.mounted) return;
      if (!saved) {
        AppSoundService.play(AppSound.notification);
        AppStatusBanner.show(
          context: context,
          message: tr(context, 'audio_save_failed'), // add this key
          icon: Icons.error_outline,
          position: AppStatusBannerPosition.top,
        );
        return;
      }
      AppSoundService.play(AppSound.notification);
      AppStatusBanner.show(
        context: context,
        message: tr(context, 'audio_saved_successfully'),
        icon: Icons.check_circle_outline,
        position: AppStatusBannerPosition.top,
      );

      AudioEditorCoordinator.resetCurrentToolState(ref);
      audioEditorViewModel.clearSelectedTool();
    } finally {
      if (loaderContext != null && loaderContext!.mounted) {
        Navigator.of(loaderContext!).pop();
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final audioEditorState = ref.watch(audioEditorViewModelProvider);
    final disableColor = AppThemeColors.editAppBarIconsDisableColor(context);
    final viewModel = ref.read(audioEditorViewModelProvider.notifier);
    return AppAppBar(
      backgroundColor: backgroundColor,
      onLeadingTap: onBack,
      title: tr(context, 'audio_edit'),
      actions: [
        AppIconButton(
          icon: Icons.check_rounded,
          containerSize: 30,
          size: AppIconSize.iconXl,
          onTap: audioEditorState.hasUnsavedChanges
              ? () => _handleSave(context, ref)
              : null,
          color: audioEditorState.hasUnsavedChanges
              ? AppColors.save
              : disableColor,
        ),
        AppIconButton(
          containerSize: 38,
          icon: Icons.more_vert,
          size: AppIconSize.iconXl,
          onTap: audioEditorState.hasUnsavedChanges
              ? () {
                  if (!context.mounted) return;
                  AppSoundService.play(AppSound.notification);
                  AppStatusBanner.show(
                    context: context,
                    message: tr(
                      context,
                      'save_change_before_another_processing',
                    ),
                    icon: Icons.info_outline,
                    position: AppStatusBannerPosition.top,
                  );
                }
              : () async {
                  final actions = [
                    DrawerAction.saveAs,
                    DrawerAction.share,
                    DrawerAction.saveToCollection,
                    DrawerAction.converter,
                    DrawerAction.compressor,
                    DrawerAction.restore,
                    DrawerAction.tutorial,
                    DrawerAction.info,
                  ];

                  final selectedId = await showDrawer(
                    context: context,
                    width: 175,
                    height: actions.length * 45.0 + 16,
                    position: DrawerPosition.topRight,
                    padding: const EdgeInsets.only(right: 6, top: 8),
                    items: actions
                        .map((action) => DrawerlItemMapper.map(context, action))
                        .toList(),
                  );

                  if (!context.mounted || selectedId == null) {
                    return;
                  }

                  switch (selectedId) {
                    case 'info':
                      viewModel.pausePlayer();
                      await AudioEditorDrawerActions.showInfo(
                        context: context,
                        ref: ref,
                        fileName: fileName,
                      );
                      break;

                    case 'share':
                      viewModel.pausePlayer();
                      await AudioActionsUtils.share(
                        filePath: viewModel.filePath,
                      );
                      break;

                    case 'savetocollection':
                      viewModel.pausePlayer();
                      await AudioActionsUtils.saveToCollection(
                        context: context,
                        fileName: fileName ?? 'Unknown',
                        filePath: viewModel.filePath,
                        ref: ref,
                      );
                      break;

                    case 'saveas':
                      viewModel.pausePlayer();
                      await SaveFileLocallyService.saveFileLocally(
                        context: context,
                        fileName: fileName ?? viewModel.fileName,
                        filePath: viewModel.filePath,
                      );
                      break;

                    case 'restore':
                      viewModel.pausePlayer();
                      await AudioEditorDrawerActions.restoreOriginal(
                        ref: ref,
                        context: context,
                      );
                      break;

                    case 'tutorial':
                      showAppBottomSheet(
                        context: context,
                        child: const FractionallySizedBox(
                          heightFactor: 0.75,
                          child: AudioEditorTutorialSheet(),
                        ),
                      );
                      break;

                    case 'compress':
                      await AudioEditorDrawerActions.confirmNavigation(
                        context: context,
                        ref: ref,
                        title: tr(context, 'leave_audio_editor_title'),
                        message: tr(context, 'leave_audio_editor_warning'),
                        onConfirm: () {
                          context.pushReplacement(
                            RoutePaths.compressor,
                            extra: (
                              filePath: viewModel.filePath,
                              fileName: fileName ?? viewModel.fileName,
                              conversionType: MediaConversionType.audio,
                            ),
                          );
                        },
                      );
                      break;

                    case 'converter':
                      await AudioEditorDrawerActions.confirmNavigation(
                        context: context,
                        ref: ref,
                        title: tr(context, 'leave_audio_editor_title'),
                        message: tr(context, 'leave_audio_editor_warning'),
                        onConfirm: () {
                          context.pushReplacement(
                            RoutePaths.converter,
                            extra: (
                              filePath: viewModel.filePath,
                              fileName: fileName ?? viewModel.fileName,
                              conversionType: MediaConversionType.audio,
                            ),
                          );
                        },
                      );
                      break;
                  }
                },
        ),
        const SizedBox(width: AppSpacing.xxs),
      ],
    );
  }
}
