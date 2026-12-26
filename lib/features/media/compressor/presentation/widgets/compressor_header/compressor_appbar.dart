import 'package:flowchat/core/utils/save/save_file_locally.dart';
import 'package:flowchat/core/utils/tr.dart';
import 'package:flowchat/core/widgets/appbars/app_app_bar.dart';
import 'package:flowchat/core/widgets/buttons/app_icon_button.dart';
import 'package:flowchat/features/media/compressor/presentation/providers/media_compressor_info_provider.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/shared/audio_info/utils/audio_file_actions_util.dart';
import 'package:flowchat/theme/base/app_icon_sizes.dart';
import 'package:flowchat/theme/base/app_spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CompressorAppbar extends ConsumerWidget implements PreferredSizeWidget {
  final Color backgroundColor;
  final VoidCallback onBack;
  final String? fileName;
  final MediaConversionType? conversionType;

  const CompressorAppbar({
    super.key,
    required this.backgroundColor,
    required this.onBack,
    this.fileName,
    required this.conversionType,
  });
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  String _getScreenTitle(BuildContext context) {
  switch (conversionType) {
    case MediaConversionType.audio:
      return tr(context, 'audio_compressor');
    case MediaConversionType.image:
      return tr(context, 'image_compressor');
    case MediaConversionType.video:
      return tr(context, 'video_compressor');
    case MediaConversionType.document:
      return tr(context, 'document_compressor');
    case null:
      return tr(context, 'media_compressor');
  }
}

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaInfo = ref.watch(mediaCompressorInfoViewmodelProvider);
    return AppAppBar(
      backgroundColor: backgroundColor,
      onLeadingTap: onBack,
      title: _getScreenTitle(context),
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
                AppIconButton(
                containerSize: 38,
                icon: Icons.bookmark_border,
                size: AppIconSize.iconLg,
                onTap: () {
                  // AudioActionsUtils.saveToCollection(
                  //   context: context,
                  //   fileName: mediaInfo.fileName,
                  //   filePath: mediaInfo.filePath,
                  // );
                },
              ),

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
    
    );
  }
}
