import 'dart:io';

import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/utils/collection_save_utils.dart';
import 'package:flowchat/core/utils/document_utils/document_opener_utils.dart';
import 'package:flowchat/core/utils/save/save_file_locally.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/core/widgets/appbars/app_app_bar.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/core/widgets/drawer/drawer_action.dart';
import 'package:flowchat/core/widgets/drawer/drawer_item_mapper.dart';
import 'package:flowchat/core/widgets/drawer/show_drawer.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_audio_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_doc_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_img_provider.dart';
import 'package:flowchat/features/media/shared/audio_info/utils/audio_file_actions_util.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../../core/storage/app_storage_type.dart';

class ConverterAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final Color backgroundColor;
  final VoidCallback onBack;
  final String? fileName;
  final MediaConversionType? conversionType;

  const ConverterAppBar({
    super.key,
    required this.backgroundColor,
    required this.onBack,
    this.fileName,
    required this.conversionType,
  });
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  Map<String, dynamic> _getConverterConfig(BuildContext context) {
    switch (conversionType) {
      case MediaConversionType.audio:
        return {
          'title': tr(context, 'audio_converter'),
          'storageType': AppStorageType.audio,
        };

      case MediaConversionType.image:
        return {
          'title': tr(context, 'image_converter'),
          'storageType': AppStorageType.images,
        };

      case MediaConversionType.video:
        return {
          'title': tr(context, 'video_converter'),
          'storageType': AppStorageType.videos,
        };

      case MediaConversionType.document:
        return {
          'title': tr(context, 'document_converter'),
          'storageType': AppStorageType.documents,
        };

      case null:
        return {
          'title': tr(context, 'media_converter'),
          'storageType': AppStorageType.audio,
        };
    }
  }

  Future<void> _refreshCollection(WidgetRef ref) async {
    switch (conversionType) {
      case MediaConversionType.image:
        await ref.read(imagesViewModelProvider).loadImages();
        break;

      case MediaConversionType.audio:
        await ref.read(audioViewModelProvider).loadAudio();
        break;

      case MediaConversionType.document:
        await ref.read(documentViewModelProvider).loadDocuments();
        break;

      case MediaConversionType.video:
      case null:
        break;
    }
  }

  Future<void> _saveToCollection({
    required BuildContext context,
    required WidgetRef ref,
    required String filePath,
    required String fileName,
    required AppStorageType storageType,
  }) async {
    final file = File(filePath);

    if (!await file.exists()) {
      if (!context.mounted) return;

      AppSoundService.play(AppSound.notification);
      AppStatusBanner.show(
        context: context,
        message: tr(context, 'saved_file_not_found'),
        icon: Icons.storage_outlined,
        position: AppStatusBannerPosition.top,
      );
      return;
    }

    if (!context.mounted) return;

    final saved = await CollectionSaveUtils.saveFile(
      context: context,
      sourceFile: file,
      type: storageType,
      fileName: fileName,
      onSaved: () => _refreshCollection(ref),
    );

    if (!saved || !context.mounted) return;

    await _refreshCollection(ref);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaInfo = ref.watch(mediaInfoViewModelProvider);
    final config = _getConverterConfig(context);
    return AppAppBar(
      backgroundColor: backgroundColor,
      onLeadingTap: onBack,
      title: config['title'],
      actions: mediaInfo.hasError
          ? []
          : [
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

              AppIconButton(
                containerSize: 38,
                icon: Icons.file_download_outlined,
                size: AppIconSize.iconLg,
                onTap: () {
                  SaveFileLocallyService.saveFileLocally(
                    context: context,
                    fileName: mediaInfo.fileName,
                    filePath: mediaInfo.filePath,
                  );
                },
              ),
              if (conversionType != MediaConversionType.document)
                AppIconButton(
                  containerSize: 38,
                  icon: Icons.bookmark_border,
                  size: AppIconSize.iconLg,
                  onTap: () async {
                    await _saveToCollection(
                      context: context,
                      ref: ref,
                      filePath: mediaInfo.filePath,
                      fileName: mediaInfo.fileName,
                      storageType: config['storageType'] as AppStorageType,
                    );
                  },
                ),
              if (conversionType != MediaConversionType.document) ...[
                AppIconButton(
                  containerSize: 38,
                  icon: Icons.share_outlined,
                  size: AppIconSize.iconMd + 1,
                  onTap: () {
                    AudioActionsUtils.share(filePath: mediaInfo.filePath);
                  },
                ),

                const SizedBox(width: AppSpacing.xxs),
              ],
              if (conversionType == MediaConversionType.document)
                AppIconButton(
                  containerSize: 38,
                  icon: Icons.more_vert,
                  size: AppIconSize.iconXl,
                  onTap: () async {
                    final actions = [
                      DrawerAction.share,
                      DrawerAction.saveToCollection,
                      DrawerAction.openWith,
                    ];

                    final selectedId = await showDrawer(
                      context: context,
                      width: 175,
                      height: actions.length * 45.0 + 16,
                      position: DrawerPosition.topRight,
                      padding: const EdgeInsets.only(right: 6, top: 8),
                      items: actions
                          .map(
                            (action) => DrawerlItemMapper.map(context, action),
                          )
                          .toList(),
                    );

                    if (!context.mounted || selectedId == null) {
                      return;
                    }

                    switch (selectedId) {
                      case 'share':
                        AudioActionsUtils.share(filePath: mediaInfo.filePath);
                        break;

                      case 'savetocollection':
                        await _saveToCollection(
                          context: context,
                          ref: ref,
                          filePath: mediaInfo.filePath,
                          fileName: mediaInfo.fileName,
                          storageType: config['storageType'] as AppStorageType,
                        );
                        break;

                      case 'openwith':
                        final opened = await DocumentOpenerUtils.open(
                          File(mediaInfo.filePath),
                        );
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
                    }
                  },
                ),
            ],
    );
  }
}
