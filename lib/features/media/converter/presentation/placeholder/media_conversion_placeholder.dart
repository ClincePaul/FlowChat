import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/converter/presentation/placeholder/audio_placeholder.dart';
import 'package:flowchat/features/media/converter/presentation/placeholder/doc_placeholder.dart';
import 'package:flowchat/features/media/converter/presentation/placeholder/image_placeholder.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MediaConversionViewPlaceholder extends ConsumerWidget {
  final MediaConversionType conversionType;
  final Color cardColor;
  final Color iconColor;
  final Color screenBgColor;
  final String originalPath;
  final String originalFileName;
  const MediaConversionViewPlaceholder({
    super.key,
    required this.conversionType,
    required this.cardColor,
    required this.iconColor,
    required this.screenBgColor,
    required this.originalPath,
    required this.originalFileName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mediaInfoState = ref.watch(mediaInfoViewModelProvider);
    switch (conversionType) {
      case MediaConversionType.audio:
        return AudioPlaceholder(
          cardColor: cardColor,
          iconColor: iconColor,
          mediaInfoState: mediaInfoState,
          originalFileName: originalFileName,
          originalPath: originalPath,
          screenBgColor: screenBgColor,
        );

      case MediaConversionType.image:
        return ImagePlaceholder(
          cardColor: cardColor,
          iconColor: iconColor,
          mediaInfoState: mediaInfoState,
          originalFileName: originalFileName,
          originalPath: originalPath,
          screenBgColor: screenBgColor,
        );
         case MediaConversionType.video:
      case MediaConversionType.document:
        return DocumentPlaceholder(
          cardColor: cardColor,
          iconColor: iconColor,
          mediaInfoState: mediaInfoState,
          originalFileName: originalFileName,
          originalPath: originalPath,
          screenBgColor: screenBgColor,
        );
    }
  }
}
