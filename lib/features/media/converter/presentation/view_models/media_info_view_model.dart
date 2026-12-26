import 'dart:io';
import 'package:flowchat/features/media/converter/data/services/audio/media_probe_service.dart';
import 'package:flowchat/features/media/converter/domain/enum/media_conversion_type.dart';
import 'package:flowchat/features/media/converter/presentation/view_models/media_info_state.dart';
import 'package:flowchat/features/media/shared/audio_info/service/audio_info_service.dart';
import 'package:flowchat/features/media/shared/document_info/service/doc_info_service.dart';
import 'package:flowchat/features/media/shared/image_info/service/image_info_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MediaInfoViewModel extends Notifier<MediaInfoState> {
  @override
  MediaInfoState build() {
    return const MediaInfoState();
  }

  Future<void> loadMediaInfo({
    required String fileName,
    required String filePath,
    required MediaConversionType conversionType,
    bool isOriginal = false,
  }) async {
    //state = const MediaInfoState(isLoading: true);
    state = MediaInfoState(
      isFileConverted: state.isFileConverted,
      isLoading: true,
      fileName: fileName,
      filePath: filePath,
      originalTypeTxt: isOriginal ? '' : state.originalTypeTxt,
    );

    switch (conversionType) {
      case MediaConversionType.audio:
        await _loadAudioInfo(filePath, isOriginal: isOriginal);
        break;

      case MediaConversionType.image:
        await _loadImageInfo(filePath, isOriginal: isOriginal);
        break;
      case MediaConversionType.document:
        await _loadDocInfo(filePath, isOriginal: isOriginal);
        break;
      case MediaConversionType.video:
        state = MediaInfoState(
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
        _setError();
        return;
      }

      final fileSize = await service.getFileSize();
      final type = service.getAudioType();
      final Duration? duration = type == 'AAC'
          ? null
          : await const MediaProbeService().getDuration(filePath) ??
                await service.getDuration();

      state = MediaInfoState(
        isFileConverted: state.isFileConverted,
        fileName: state.fileName,
        filePath: state.filePath,
        mediaInfoDivOneTxt: type,
        mediaInfoDivTwoTxt: service.formatBytes(fileSize),
        mediaInfoDivThreeTxt: service.formatDuration(duration),
        originalTypeTxt: isOriginal ? type : state.originalTypeTxt,
      );
    } catch (_) {
      _setError();
    }
  }

  Future<void> _loadImageInfo(
    String filePath, {
    required bool isOriginal,
  }) async {
    try {
      final file = File(filePath);

      if (!await file.exists()) {
        _setError();
        return;
      }

      final service = ImageInfoService(file);
      final imageInfo = await service.loadImageInfo();

      if (imageInfo == null) {
        _setError();
        return;
      }

      state = MediaInfoState(
        isFileConverted: state.isFileConverted,
        fileName: state.fileName,
        filePath: state.filePath,
        mediaInfoDivOneTxt: imageInfo.fileType,
        mediaInfoDivTwoTxt: imageInfo.fileSize,
        mediaInfoDivThreeTxt: '${imageInfo.width} × ${imageInfo.height}',
        originalTypeTxt: isOriginal
            ? imageInfo.fileType
            : state.originalTypeTxt,
      );
    } catch (_) {
      _setError();
    }
  }

  Future<void> _loadDocInfo(String filePath, {required bool isOriginal}) async {
    try {
      final file = File(filePath);

      if (!await file.exists()) {
        _setError();
        return;
      }

      final service = DocumentInfoService(file);
      final docInfo = await service.loadDocumentInfo();

      if (docInfo == null) {
        _setError();
        return;
      }

      state = MediaInfoState(
        isFileConverted: state.isFileConverted,
        fileName: state.fileName,
        filePath: state.filePath,
        mediaInfoDivOneTxt: docInfo.extension,
        mediaInfoDivTwoTxt: docInfo.fileSize,
        mediaInfoDivThreeTxt: docInfo.fileCategory,
        originalTypeTxt: isOriginal ? docInfo.fileType : state.originalTypeTxt,
      );
    } catch (_) {
      _setError();
    }
  }

  void _setError() {
    state = MediaInfoState(
      isFileConverted: state.isFileConverted,
      hasError: true,
      fileName: state.fileName,
      filePath: state.filePath,
      originalTypeTxt: state.originalTypeTxt,
    );
  }

  void setFileConverted(bool value) {
    state = state.copyWith(isFileConverted: value);
  }
}
