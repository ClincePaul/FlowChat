import 'dart:io';

import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/storage/app_storage_type.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/collection_save_utils.dart';
import 'package:flowchat/core/utils/document_utils/document_opener_utils.dart';
import 'package:flowchat/core/utils/save/save_file_locally.dart';
import 'package:flowchat/core/utils/share/share_utils.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/appbars/app_app_bar.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/dialogue_box/app_warning_dialog.dart';
import 'package:flowchat/core/widgets/drawer/drawer_action.dart';
import 'package:flowchat/core/widgets/drawer/drawer_item_mapper.dart';
import 'package:flowchat/core/widgets/drawer/show_drawer.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/document_viewer/utils/doc_temp_file_service.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_doc_provider.dart';
import 'package:flowchat/features/media/shared/document_info/doc_information/doc_info_sheet.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DocPreviewAppbar extends ConsumerWidget implements PreferredSizeWidget {
  final VoidCallback onBack;
  final String? fileName;
  final String? filepath;
  final Color bgColor;
  final VoidCallback? onDeleteClicked;
  final bool? isPdfAvailable;

  const DocPreviewAppbar({
    super.key,
    required this.onBack,
    this.fileName,
    this.filepath,
    required this.bgColor,
    this.onDeleteClicked,
    this.isPdfAvailable,
  });
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return AppAppBar(
      backgroundColor: bgColor,
      onLeadingTap: onBack,
      title: 'Document Preview',
      actions: [
        Transform.flip(
          flipX: true,
          child: AppIconButton(
            containerSize: 40,
            icon: Icons.reply_all_outlined,
            size: AppIconSize.iconLg,
            onTap: () {
              //pending_work
            },
          ),
        ),
        const SizedBox(width: AppSpacing.xxs),
        AppIconButton(
          containerSize: 38,
          icon: Icons.file_download_outlined,
          size: AppIconSize.iconLg,
          onTap: () async {
            if (filepath == null) return;
            await SaveFileLocallyService.saveFileLocally(
              context: context,
              filePath: filepath!,
              fileName: fileName ?? 'FlowChat Document',
            );
          },
        ),
        const SizedBox(width: AppSpacing.xxs),
        AppIconButton(
          containerSize: 38,
          icon: Icons.share_outlined,
          size: AppIconSize.iconLg,
          onTap: () async {
            if (filepath == null) return;
            await ShareUtils.shareImage(File(filepath!));
          },
        ),

        AppIconButton(
          containerSize: 39,
          icon: Icons.more_vert,
          onTap: () async {
            final actions = [
              DrawerAction.info,
              DrawerAction.saveToCollection,
              DrawerAction.openWith,
              DrawerAction.converter,
              DrawerAction.compressor,
              DrawerAction.delete,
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
                if (filepath == null) return;

                showAppBottomSheet(
                  context: context,
                  child: SizedBox(
                    height: 495,
                    child: DocumentInfoOverlay(
                      documentFile: File(filepath!),
                      fileName: fileName,
                    ),
                  ),
                );
                break;

              case 'savetocollection':
                if (filepath == null) return;
                await CollectionSaveUtils.saveFile(
                  context: context,
                  sourceFile: File(filepath!),
                  type: AppStorageType.documents,
                  fileName: fileName ?? 'FlowChat Document',
                  onSaved: () =>
                      ref.read(documentViewModelProvider).loadDocuments(),
                );
                break;

              case 'openwith':
                if (filepath == null) return;
                final opened = await DocumentOpenerUtils.open(File(filepath!));

                if (!opened && context.mounted) {
                  AppSoundService.play(AppSound.notification);
                  AppStatusBanner.show(
                    context: context,

                    message: tr(context, "unable_to_open_document"),
                    icon: Icons.account_circle_outlined,
                    position: AppStatusBannerPosition.top,
                  );
                }
                break;

              case 'converter':
                if (filepath == null) return;

                try {
                  final tempFilePath = await TempFileUtils.createTempCopy(
                    sourcePath: filepath!,
                  );

                  if (!context.mounted) return;

                  context.push(
                    RoutePaths.converter,
                    extra: (
                      filePath: tempFilePath,
                      fileName: fileName,
                      conversionType: MediaConversionType.document,
                    ),
                  );
                } catch (e) {
                  if (!context.mounted) return;
                  AppStatusBanner.show(
                    context: context,
                    message: tr(context,'doc_conversion_failed'),
                    icon: Icons.error_outline,
                    position: AppStatusBannerPosition.top,
                  );
                }
                break;

              case 'compressor':
                if (filepath == null) return;

                try {
                  final tempFilePath = await TempFileUtils.createTempCopy(
                    sourcePath: filepath!,
                  );

                  if (!context.mounted) return;

                  context.push(
                    RoutePaths.compressor,
                    extra: (
                      filePath: tempFilePath,
                      fileName: fileName,
                      conversionType: MediaConversionType.document,
                    ),
                  );
                } catch (e) {
                  if (!context.mounted) return;
                  AppStatusBanner.show(
                    context: context,
                    message: tr(context,'doc_compression_failed'),
                    icon: Icons.error_outline,
                    position: AppStatusBannerPosition.top,
                  );
                }
                break;

              case 'delete':
                if (onDeleteClicked != null) {
                  AppWarningDialog.show(
                    context: context,
                    title: tr(context, "doc_delete_title"),
                    message: tr(context, "doc_delete_message"),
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

  static Future<void> confirmNavigation({
    required BuildContext context,
    required WidgetRef ref,
    required String title,
    required String message,
    required VoidCallback onConfirm,
  }) async {
    AppWarningDialog.show(
      context: context,
      title: title,
      message: message,
      acceptText: tr(context, 'continue'),
      onAccept: () {
        if (!context.mounted) return;
        onConfirm();
      },
    );
  }
}
