import 'package:flowchat/core/storage/collection_item.dart';
import 'package:flowchat/core/utils/formatters/date_time_formatter.dart';
import 'package:flowchat/core/utils/formatters/file_size_formatter.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_doc_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_doc_audio_icon_box.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_document/collection_file_type.dart';
import 'package:flowchat/routes/route_paths.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class CollectionDocumentTile extends ConsumerWidget {
  final CollectionItem item;
  final bool isSelectionMode;
  final String date;

  const CollectionDocumentTile({
    super.key,
    required this.item,
    required this.isSelectionMode,
    required this.date,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fileInfo = CollectionFileType.fromFileName(item.fileName);

    final selected = ref.watch(
      documentViewModelProvider.select(
        (vm) => vm.selectedIds.contains(item.id),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        onTap: () async {
          if (isSelectionMode) {
            ref.read(documentViewModelProvider).toggleItemSelection(item.id);
            return;
          }
          final result = await context.push<String?>(
            RoutePaths.docPreview,
            extra: (
              fileName: item.fileName,
              filePath: item.filePath,
              isFromCollectionScreen: true,
            ),
          );

          if (result == null) {
            await ref.read(documentViewModelProvider).deleteSingleItem(item);
          }
        },
        onLongPress: () async {
          if (isSelectionMode) return;
          await HapticUtils.longPress();
          final viewModel = ref.read(documentViewModelProvider);

          viewModel.enterSelectionMode();
          viewModel.toggleItemSelection(item.id);
        },

        child: Padding(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.s,
            horizontal: AppSpacing.xxs,
          ),
          child: Row(
            children: [
              buildFileTypeContainer(
                context: context,
                fileType: fileInfo.type,
                fileTypeColor: fileInfo.color,
              ),
              const SizedBox(width: AppSpacing.smPlus),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.fileName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontSize: 13.5,
                        fontWeight: FontWeight.normal,
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xxs+1),

                    Row(
                      children: [
                        Text(
                          FileSizeFormatter.format(item.size),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: AppThemeColors.curveGraphRgbaTextColor(
                                  context,
                                ),
                              ),
                        ),

                        const SizedBox(width: AppSpacing.sm),

                        Container(
                          height: 14,
                          width: 1,
                          color: AppThemeColors.curveGraphRgbaTextColor(
                            context,
                          ).withValues(alpha: 0.25),
                        ),

                        const SizedBox(width: AppSpacing.sm),

                        Expanded(
                          child: Text(
                            '$date • ${TimeFormatter.format(item.savedAt)}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: AppThemeColors.curveGraphRgbaTextColor(
                                    context,
                                  ),
                                ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              if (isSelectionMode) ...[
                const SizedBox(width: AppSpacing.lgPlus),
                Container(
                  width: 17,
                  height: 17,
                  decoration: BoxDecoration(
                    color: selected ? Colors.blue : Colors.transparent,
                    borderRadius: BorderRadius.circular(AppRadius.xxs),
                    border: Border.all(
                      color: selected ? Colors.blue : Colors.grey,
                      width: 1,
                    ),
                  ),
                  child: selected
                      ? const Icon(
                          Icons.check,
                          color: Colors.white,
                          size: AppIconSize.iconSm,
                          fontWeight: FontWeight.bold,
                        )
                      : null,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
