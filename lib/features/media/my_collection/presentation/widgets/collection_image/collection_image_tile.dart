import 'dart:io';
import 'package:flowchat/core/storage/collection_item.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/features/media/image_viewer/presentation/model/image_preview_options.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_img_provider.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CollectionImageTile extends ConsumerWidget {
  final CollectionItem item;
  final bool isSelectionMode;

  const CollectionImageTile({
    super.key,
    required this.item,
    required this.isSelectionMode,
  });

  Future<void> _openPreview(BuildContext context, WidgetRef ref) async {
    final editedFile = await context.push<File>(
      RoutePaths.imagePreview,
      extra: (
        file: File(item.filePath),
        name: tr(context, 'media_preview_title'),
        isFromOthersProfile: false,
        setProfileImage: false,
        showReplyBar: false,
        isfromCollectionScreen:true,
        hideOptionsList: const ImagePreviewOptions(
          showSearchInWeb: false,
          showViewInGallery: false,
          showReport: false
        ),
      
      ),
    );

    final viewModel = ref.read(imagesViewModelProvider);

    if (editedFile == null) {
      await viewModel.deleteSingleItem(item); // deletes exactly THIS item
      return;
    }

    if (editedFile.path == item.filePath) return;
    await FileImage(File(item.filePath)).evict();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      imagesViewModelProvider.select((vm) => vm.selectedIds.contains(item.id)),
    );

    return GestureDetector(
      onTap: isSelectionMode
          ? () => ref.read(imagesViewModelProvider).toggleItemSelection(item.id)
          : () => _openPreview(context, ref),
      onLongPress: () async {
        if (!isSelectionMode) {
          await HapticUtils.longPress();
          final viewModel = ref.read(imagesViewModelProvider);
          viewModel.enterSelectionMode();
          viewModel.toggleItemSelection(item.id);
        }
      },
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.xsPlus),
            child: Image.file(
              File(item.filePath),
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                child: const Icon(Icons.broken_image_outlined),
              ),
            ),
          ),
          if (isSelectionMode)
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppRadius.xsPlus),
                  color: selected
                      ? Colors.black.withValues(alpha: 0.45)
                      : Colors.transparent,
                ),
              ),
            ),
          if (isSelectionMode)
            Positioned(
              bottom: 4,
              right: 4,
              child: Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: selected ? Colors.blue : Colors.transparent,
                  borderRadius: BorderRadius.circular(AppRadius.xs),
                  border: Border.all(
                    color: selected ? Colors.blue : Colors.white,
                    width: 1.5,
                  ),
                ),
                child: selected
                    ? const Icon(
                        Icons.check,
                        color: Colors.white,
                        size: AppIconSize.iconSm,
                      )
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}
