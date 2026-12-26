import 'dart:io';
import 'package:flowchat/core/constants/media/media_action.dart';
import 'package:flowchat/core/constants/media/media_action_config.dart';
import 'package:flowchat/core/constants/media/media_type.dart';
import 'package:flowchat/core/constants/media/media_type_config.dart';
import 'package:flowchat/core/models/media/media_option.dart';
import 'package:flowchat/core/models/media/media_pick_option.dart';
import 'package:flowchat/core/state/media/media_service_provider.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/widgets/bottom_sheets/media/media_picker_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MediaFlow {
  static void open({
    required BuildContext context,
    required WidgetRef ref,
    required File? currentFile,
    required VoidCallback onRemove,
    required Function(File) onPicked,
    required VoidCallback onPickedError,
    required Function(File) onViewed,
    required List<MediaType> allowedTypes,
  }) {
    FocusManager.instance.primaryFocus?.unfocus();

    // Wait for the keyboard dismissal animation to settle.
    Future.delayed(const Duration(milliseconds: 150), () {
      if (!context.mounted) return;

      final hasImage = currentFile != null;

      if (hasImage) {
        _showActionSheet(
          context,
          ref,
          currentFile,
          onRemove,
          onPicked,
          onPickedError,
          onViewed,
          allowedTypes,
        );
      } else {
        _showPickerSheet(context, ref, onPicked, onPickedError, allowedTypes);
      }
    });
  }

  static void _showActionSheet(
    BuildContext context,
    WidgetRef ref,
    File currentFile,
    VoidCallback onRemove,
    Function(File) onPicked,
    VoidCallback onPickedError,
    Function(File) onViewed,
    List<MediaType>? allowedTypes,
  ) {
    //final mediaService = ref.read(mediaServiceProvider);

    final options = [
      for (final action in MediaAction.values)
        MediaOptionModel(
          icon: mediaActionConfig[action]!.icon,
          label: mediaActionConfig[action]!.label,
          iconColor: mediaActionConfig[action]!.iconColor,
          onTap: () async {
            switch (action) {
              case MediaAction.view:
                onViewed(currentFile);
                break;

              case MediaAction.change:
                _showPickerSheet(
                  context,
                  ref,
                  onPicked,
                  onPickedError,
                  allowedTypes ?? [],
                );
                break;

              case MediaAction.remove:
                onRemove();
                break;
            }
          },
        ),
    ];

    showAppBottomSheet(
      context: context,
      child: SizedBox(
        height:165,
        child: MediaPickerSheet(options: options),
      ),
    );
  }

  static void _showPickerSheet(
    BuildContext context,
    WidgetRef ref,
    Function(File) onPicked,
    VoidCallback onPickedError,
    List<MediaType> allowedTypes,
  ) {
    final mediaService = ref.read(mediaServiceProvider);

    final options = [
      for (final type in allowedTypes)
        if (mediaTypeConfig[type] != null && mediaTypeConfig[type]!.isEnabled)
          MediaOptionModel(
            icon: mediaTypeConfig[type]!.icon,
            label: mediaTypeConfig[type]!.label,
            iconColor: mediaTypeConfig[type]!.iconColor,
            onTap: () async {
              File? file;

              switch (type) {
                case MediaType.camera:
                  file = await mediaService.pickFromCamera();
                  break;

                case MediaType.gallery:
                  file = await mediaService.pickFromGallery();
                  break;

                case MediaType.file:
                  file = await mediaService.pickFromFileSystem(
                    type: MediaPickType.image,
                  );
                  break;

                default:
                  return;
              }

              if (file == null) {
                onPickedError();
                return;
              }

              onPicked(file);
            },
          ),
    ];

    showAppBottomSheet(
      context: context,
      child: SizedBox(
        height:165,
        child: MediaPickerSheet(options: options),
      ),
    );
  }
}
