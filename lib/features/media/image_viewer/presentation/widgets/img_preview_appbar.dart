import 'dart:math' as math;

import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/appbars/app_app_bar.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_warning_dialog.dart';
import 'package:flowchat/core/widgets/drawer/drawer_action.dart';
import 'package:flowchat/core/widgets/drawer/drawer_item_mapper.dart';
import 'package:flowchat/core/widgets/drawer/show_drawer.dart';
import 'package:flowchat/features/media/image_viewer/presentation/model/image_preview_options.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ImgPreviewAppbar extends ConsumerWidget implements PreferredSizeWidget {
  final String? name;
  final bool? hideOptions;
  // final bool isFromProfile;
  final Future<void> Function()? onLeadingTap;
  final VoidCallback? onEditClicked;
  final VoidCallback? onDeleteClicked;
  final VoidCallback? onInfoClicked;
  final VoidCallback? onSetAsProfilePictureClicked;
  final Future<void> Function()? onShareClicked;
  final Future<void> Function()? onCopyClicked;
  final Future<void> Function()? onViewInGalleryClicked;
  final Future<void> Function()? onSetAsWallpaperClicked;
  final Future<void> Function()? onSearchInWebClicked;
  final Future<void> Function()? onExtractContentsClicked;
  final Future<void> Function()? onSaveToCollectionClicked;
  final Future<void> Function()? onSaveClicked;
  final ImagePreviewOptions? hideOptionsList;

  const ImgPreviewAppbar({
    super.key,
    this.name,
    this.hideOptions = false,
    // this.isFromProfile = false,
    this.onLeadingTap,
    this.onEditClicked,
    this.onDeleteClicked,
    this.onInfoClicked,
    this.onShareClicked,
    this.onCopyClicked,
    this.onViewInGalleryClicked,
    this.onSetAsWallpaperClicked,
    this.onSetAsProfilePictureClicked,
    this.onSearchInWebClicked,
    this.onExtractContentsClicked,
    this.onSaveToCollectionClicked,
    this.onSaveClicked,
    this.hideOptionsList,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final enableColor = AppThemeColors.imgPreviewAppbarIconColor(context);

    return AppAppBar(
      backgroundColor: AppThemeColors.screenBgColor(context),
      title: (name?.isNotEmpty ?? false)
          ? name!
          : tr(context, 'media_preview_title'),

      onLeadingTap: () async {
        if (onLeadingTap != null) {
          await onLeadingTap!();
        }
      },

      actions: hideOptions == true
          ? []
          : [
              /// UNDO
             

              /// REDO
              Transform(
                alignment: Alignment.center,
                transform: Matrix4.rotationY(math.pi),
                child: AppIconButton(
                  containerSize: 38,
                  size: AppIconSize.iconLg,
                  icon: Icons.reply_all,
                  onTap: () {
                    //pending_work
                  },
                  color: enableColor,
                ),
              ),
              const SizedBox(width: AppSpacing.xxs),
              /// SAVE
            
               AppIconButton(
                containerSize: 38,
                size: AppIconSize.iconLg,
                icon: Icons.download,
                onTap: () {
                  if (onSaveClicked != null) {
                    onSaveClicked!();
                  }
                },
                color: enableColor,
              ),
               const SizedBox(width: AppSpacing.xxs),
              AppIconButton(
                containerSize: 38,
                size: AppIconSize.iconMd,
                icon: Icons.border_color_outlined,
                onTap: () async {
                  if (onEditClicked != null) {
                    onEditClicked!();
                  }
                },
                color: enableColor,
              ),

              /// MORE
              AppIconButton(
                containerSize: 39,
                icon: Icons.more_vert,
                color: enableColor,
                onTap: () async {
                  final previewOptions =
                      hideOptionsList ?? const ImagePreviewOptions();
                  final actions = [
                    if (previewOptions.showInfo) DrawerAction.info,
                    if (previewOptions.showShare) DrawerAction.share,
                    if (previewOptions.showCopy) DrawerAction.copy,
                    if (previewOptions.showViewInGallery)
                      DrawerAction.viewingallery,
                    if (previewOptions.showSetAsWallpaper)
                      DrawerAction.setAsWallpaper,
                    if (previewOptions.showSetAsProfilePicture)
                      DrawerAction.setAsProfilePicture, //isfromprofile
                    if (previewOptions.showSaveToCollection)
                      DrawerAction.saveToCollection,
                    if (previewOptions.showExtractContents)
                      DrawerAction.extractContents,
                    if (previewOptions.showSearchInWeb)
                      DrawerAction.searchInWeb,
                    if (previewOptions.showDelete) DrawerAction.delete,
                    if (previewOptions.showReport) DrawerAction.report,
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
                      if (onInfoClicked != null) {
                        onInfoClicked!();
                      }
                      break;

                    case 'share':
                      if (onShareClicked != null) {
                        onShareClicked!();
                      }
                      break;
                    case 'copy':
                      if (onCopyClicked != null) {
                        await Future<void>.delayed(
                          const Duration(milliseconds: 250),
                        );
                        await onCopyClicked!();
                      }
                      break;
                    case 'viewingallery':
                      if (onViewInGalleryClicked != null) {
                        onViewInGalleryClicked!();
                      }
                      break;
                    case 'setAsWallpaper':
                      if (onSetAsWallpaperClicked != null) {
                        onSetAsWallpaperClicked!();
                      }
                      break;
                    case 'setAsProfilePicture':
                      if (onSetAsProfilePictureClicked != null) {
                        onSetAsProfilePictureClicked!();
                      }
                      break;
                    case 'searchInWeb':
                      if (onSearchInWebClicked != null) {
                        await onSearchInWebClicked!();
                      }
                      break;
                    case 'extractContents':
                      if (onExtractContentsClicked != null) {
                        await onExtractContentsClicked!();
                      }
                      break;

                    case 'savetocollection':
                      if (onSaveToCollectionClicked != null) {
                        await onSaveToCollectionClicked!();
                      }
                      break;

                    case 'delete':
                      if (onDeleteClicked != null) {
                        AppWarningDialog.show(
                          context: context,
                          title: tr(context, "delete_title"),
                          message: tr(context, "delete_message"),
                          acceptText: tr(context, "delete"),
                          declineText: tr(context, "close"),
                          onDiscardTextColor: Colors.blue,
                          onAcceptTextColor: AppColors.remove,
                          onAccept: () {
                            onDeleteClicked!();
                          },
                        );
                      }
                      break;
                  }
                },
              ),
           
            ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
