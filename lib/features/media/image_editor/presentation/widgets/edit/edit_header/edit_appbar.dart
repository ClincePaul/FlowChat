import 'dart:io';

import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/storage/app_storage_type.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/collection_save_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/appbars/app_app_bar.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_warning_dialog.dart';
import 'package:flowchat/core/widgets/drawer/drawer_action.dart';
import 'package:flowchat/core/widgets/drawer/drawer_item_mapper.dart';
import 'package:flowchat/core/widgets/drawer/show_drawer.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/image_editor/presentation/providers/history_provider.dart';
import 'package:flowchat/features/media/image_editor/presentation/viewmodel/history/history_coordinator.dart';
import 'package:flowchat/features/media/image_editor/presentation/widgets/tutorials/tutorial_sheet.dart';
import 'package:flowchat/features/media/shared/image_info/image_information/image_info_sheet.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_img_provider.dart';
import 'package:flowchat/features/media/shared/image_info/utils/image_temp_copy_service_utils.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class EditScreenAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final String? name;
  final Future<void> Function()? onLeadingTap;
  final VoidCallback onImageSave;
  final File imageFile;

  const EditScreenAppBar({
    super.key,
    this.name,
    this.onLeadingTap,
    required this.onImageSave,
    required this.imageFile,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final historyState = ref.watch(historyViewModelProvider);

    final enableColor = AppThemeColors.editAppBarIconsEnableColor(context);
    final disableColor = AppThemeColors.editAppBarIconsDisableColor(context);

    return AppAppBar(
      title: (name?.isNotEmpty ?? false) ? name! : tr(context, 'Edit_Photo'),
      backgroundColor: AppThemeColors.screenBgColor(context),
      onLeadingTap: () async {
        if (onLeadingTap != null) {
          await onLeadingTap!();
        }
      },

      actions: [
        /// UNDO
        AppIconButton(
          containerSize: 36,
          icon: Icons.undo,
          onTap: historyState.canUndo
              ? () => HistoryCoordinator.undo(ref)
              : null,
          color: historyState.canUndo ? enableColor : disableColor,
        ),

        /// REDO
        AppIconButton(
          containerSize: 36,
          icon: Icons.redo,
          onTap: historyState.canRedo
              ? () => HistoryCoordinator.redo(ref)
              : null,
          color: historyState.canRedo ? enableColor : disableColor,
        ),

        /// SAVE
        const SizedBox(width: AppSpacing.xxs),

        AppIconButton(
          containerSize: 36,
          icon: Icons.download_done,
          onTap: historyState.canUndo
              ? () {
                  onImageSave();
                }
              : null,
          color: historyState.canUndo ? AppColors.save : disableColor,
        ),

        /// HistoryCoordinator.discardCurrentSession(ref);
        AppIconButton(
          containerSize: 38,
          icon: Icons.more_vert,
          onTap: historyState.canUndo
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
                  HistoryCoordinator.discardCurrentSession(ref);
                  final actions = [
                    DrawerAction.saveToCollection,
                    DrawerAction.converter,
                    DrawerAction.compressor,
                    DrawerAction.tutorial,
                    DrawerAction.info,
                  ];

                  final selectedId = await showDrawer(
                    context: context,
                    width: 170,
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
                    case 'savetocollection':
                      await CollectionSaveUtils.saveFile(
                        context: context,
                        sourceFile: imageFile,
                        type: AppStorageType.images,
                        fileName: imageFile.uri.pathSegments.last,
                        onSaved: () => ref.read(imagesViewModelProvider).loadImages(),
                      );
                      break;

                    case 'tutorial':
                      await showAppBottomSheet(
                        context: context,
                        child: const FractionallySizedBox(
                          heightFactor: 0.75,
                          child: TutorialBottomSheet(),
                        ),
                      );
                      break;
                    case 'info':
                      await showAppBottomSheet(
                        context: context,
                        child: SizedBox(
                          height: 500,
                          child: ImageInfoOverlay(imageFile: imageFile),
                        ),
                      );
                      break;

                    case 'compress':
                      AppWarningDialog.show(
                        context: context,
                        title: tr(context, 'leave_image_editor_title'),
                        message: tr(context, 'leave_image_editor_warning'),
                        acceptText: tr(context, 'continue'),
                        onAccept: () async {
                          if (!context.mounted) return;

                          await navigateToImageTool(
                            context: context,
                            route: RoutePaths.compressor,
                            imageFile: imageFile,
                          );
                        },
                      );
                      break;

                    case 'converter':
                      AppWarningDialog.show(
                        context: context,
                        title: tr(context, 'leave_image_editor_title'),
                        message: tr(context, 'leave_image_editor_warning'),
                        acceptText: tr(context, 'continue'),
                        onAccept: () async {
                          if (!context.mounted) return;

                          await navigateToImageTool(
                            context: context,
                            route: RoutePaths.converter,
                            imageFile: imageFile,
                          );
                        },
                      );
                      break;
                  }
                },
        ),
      ],
    );
  }

  Future<void> navigateToImageTool({
    required BuildContext context,
    required String route,
    required File imageFile,
  }) async {
    try {
      final tempPath = await const ImageEditTempCopyService().createCopy(
        sourcePath: imageFile.path,
      );

      if (!context.mounted) {
        await const ImageEditTempCopyService().deleteCopy(tempPath);
        return;
      }

      context.pushReplacement(
        route,
        extra: (
          filePath: tempPath,
          fileName: imageFile.uri.pathSegments.last,
          conversionType: MediaConversionType.image,
        ),
      );
    } catch (e) {
      // Handle temporary copy creation failure.
    }
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
