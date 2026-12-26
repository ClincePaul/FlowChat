import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/converter/presentation/providers/audio/audio_format_provider.dart';
import 'package:flowchat/features/media/converter/presentation/providers/document/doc_format_provider.dart';
import 'package:flowchat/features/media/converter/presentation/providers/image/image_format_provider.dart';
import 'package:flowchat/features/media/converter/presentation/providers/media_info_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final mediaCleanupCoordinatorProvider = Provider<MediaCleanupCoordinator>(
  (ref) => MediaCleanupCoordinator(ref),
);

class MediaCleanupCoordinator {
  final Ref _ref;
  const MediaCleanupCoordinator(this._ref);

  Future<void> cleanup({
    required MediaConversionType type,
    required String originalPath,
  }) async {
    final currentPath = _ref.read(mediaInfoViewModelProvider).filePath;

    switch (type) {
      case MediaConversionType.audio:
        await _ref.read(audioFormatViewModelProvider.notifier).deleteFiles(
              originalPath: originalPath,
              currentPath: currentPath,
            );
        break;

      case MediaConversionType.image:
       await _ref.read(imageFormatViewModelProvider.notifier).deleteFiles(
              originalPath: originalPath,
              currentPath: currentPath,
            );
        break;
      
      case MediaConversionType.document:
         await _ref.read(documentFormatViewModelProvider.notifier).deleteFiles(
              originalPath: originalPath,
              currentPath: currentPath,
            );
        break;
        case MediaConversionType.video:
        break;
    }
  }
}