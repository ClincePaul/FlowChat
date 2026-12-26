import 'dart:io';
import 'package:flowchat/core/services/sound/app_sound_service.dart';
import 'package:flowchat/core/storage/collection_item.dart';
import 'package:flowchat/core/utils/bottom_sheet_utils.dart';
import 'package:flowchat/core/utils/formatters/date_time_formatter.dart';
import 'package:flowchat/core/utils/formatters/file_size_formatter.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/utils/vibrate_utils.dart';
import 'package:flowchat/core/widgets/app_status_banner/app_status_banner.dart';
import 'package:flowchat/features/media/audio_viewer/presentation/view/audio_preview.dart';
import 'package:flowchat/features/media/my_collection/presentation/providers/collection_audio_provider.dart';
import 'package:flowchat/features/media/my_collection/presentation/widgets/collection_doc_audio_icon_box.dart';
import 'package:flowchat/theme/app_widgets_theme.dart';
import 'package:flowchat/theme/base/app_colors.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_radius.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CollectionAudioTile extends ConsumerWidget {
  final CollectionItem item;
  final bool isSelectionMode;
  final String date;

  const CollectionAudioTile({
    super.key,
    required this.item,
    required this.isSelectionMode,
    required this.date,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(
      audioViewModelProvider.select((vm) => vm.selectedIds.contains(item.id)),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.s),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        onTap: () async {
          if (isSelectionMode) {
            ref.read(audioViewModelProvider).toggleItemSelection(item.id);

            return;
          }

          await _openAudio(context, ref);
        },
        onLongPress: () async {
          if (isSelectionMode) return;

          await HapticUtils.longPress();

          final viewModel = ref.read(audioViewModelProvider);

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
                fileType: null,
                fileTypeColor: AppColors.audio,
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

                    const SizedBox(height: AppSpacing.xxs + 1),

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
                          height: 12,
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

  Future<void> _openAudio(BuildContext context, WidgetRef ref) async {
    final file = File(item.filePath);

    if (!await file.exists()) {
      if (!context.mounted) return;
      AppSoundService.play(AppSound.notification);
      AppStatusBanner.show(
        context: context,
        message: tr(context, 'unable_to_open_audio'),
        icon: Icons.error_outline,
        position: AppStatusBannerPosition.top,
      );
      return;
    }

    if (!context.mounted) return;
    showAppBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      child: AudioPreview(
        fileName: item.fileName,
        filePath: item.filePath,
        date: '$date • ${TimeFormatter.format(item.savedAt)}',
        isFromCollectionScreen: true,
        onDeleteClicked: () async {
          await Future.delayed(const Duration(milliseconds: 250));
          AppSoundService.play(AppSound.delete);
          await ref.read(audioViewModelProvider).deleteSingleItem(item);
          if (!context.mounted) return;
          Navigator.of(context).pop();
        },
      ),
    );
  }
}
