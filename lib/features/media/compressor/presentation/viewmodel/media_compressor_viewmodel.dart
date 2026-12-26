import 'dart:io';
import 'package:flowchat/features/media/compressor/presentation/viewmodel/media_compressor_state.dart';
import 'package:flowchat/features/media/converter/data/services/audio/media_probe_service.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/shared/audio_info/service/audio_info_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MediaCompressorViewmodel extends Notifier<MediaCompressorState> {

  @override
  MediaCompressorState build() {
    return const MediaCompressorState();
  }

  Future<void> loadMediaInfo({
    required String fileName,
    required String filePath,
    required MediaConversionType conversionType,
    bool isOriginal = false,
  }) async {
    //state = const MediaInfoState(isLoading: true);
    state = MediaCompressorState(
      isLoading: true,
      fileName: fileName,
      filePath: filePath,
      originalTypeTxt: isOriginal ? '' : state.originalTypeTxt,
    );

    switch (conversionType) {
      case MediaConversionType.audio:
        // _audioService = AudioInfoService(File(filePath));
        await _loadAudioInfo(filePath, isOriginal: isOriginal);
        //  await _loadAudioInfo(filePath);
        break;

      case MediaConversionType.image:
      case MediaConversionType.video:
      case MediaConversionType.document:
        // state = const MediaInfoState(hasError: true);
        state = MediaCompressorState(
          hasError: true,
          fileName: state.fileName,
          filePath: state.filePath,
          originalTypeTxt: state.originalTypeTxt,
        );
        break;
    }
  }



  Future<void> _loadAudioInfo(
    String filePath, {
    required bool isOriginal,
  }) async {
    try {
      final service = AudioInfoService(File(filePath));

      if (!await File(filePath).exists()) {
        state = MediaCompressorState(
          hasError: true,
          fileName: state.fileName,
          filePath: state.filePath,
          originalTypeTxt: state.originalTypeTxt,
        );
        return;
      }

      final fileSize = await service.getFileSize();
      final type = service.getAudioType();
      final Duration? duration = type == 'AAC'
          ? null
          : await const MediaProbeService().getDuration(filePath) ??
                await service.getDuration();

      state = MediaCompressorState(
        fileName: state.fileName,
        filePath: state.filePath,
        mediainfotextone: service.formatDuration(duration),
        mediaInfoDivOneTxt: type,
        mediaInfoDivTwoTxt: service.formatBytes(fileSize),
        mediaInfoDiv3Txt: '',
        originalTypeTxt: isOriginal ? type : state.originalTypeTxt,
      );
    } catch (_) {
      state = MediaCompressorState(
        hasError: true,
        fileName: state.fileName,
        filePath: state.filePath,
        originalTypeTxt: state.originalTypeTxt,
      );
    }
  }

  //  Future<void> _loadImageInfo() async {
  //   try {
  //     final result = await _imageService.loadImageInfo();
  //     if (!mounted) return;
  //     setState(() {
  //       _imageInfo = result;
  //       _loading = false;
  //       _hasError = result == null;
  //     });
  //   } catch (_) {
  //     if (!mounted) return;
  //     setState(() {
  //       _loading = false;
  //       _hasError = true;
  //     });
  //   }
  // }
}
