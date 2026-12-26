import 'dart:io';
import 'package:ffmpeg_kit_flutter_new_audio/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new_audio/return_code.dart';
import 'package:flowchat/core/utils/formatters/time_duration_formater.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_edit_tool_type.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_tool_range_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/trim/trim_state.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_codec_utils.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_temp_file_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class TrimViewModel extends Notifier<TrimState> {
  @override
  TrimState build() {
    ref.listen<AudioEditorState>(audioEditorViewModelProvider, (
      previous,
      next,
    ) {
      final justSaved =
          previous?.hasUnsavedChanges == true &&
          next.hasUnsavedChanges == false;
      if (justSaved && state.isTrimmed) {
        state = state.copyWith(
          isTrimmed: false,
          trimmedFilePath: '',
          start: Duration.zero,
          end: state.duration,
        );
      }
    });
    return const TrimState();
  }

  final tempFileService = const AudioTempFileService();

  void initialize(Duration duration) {
    if (duration <= Duration.zero) {
      return;
    }
    final audioEditorViewModel = ref.read(
      audioEditorViewModelProvider.notifier,
    );
    final currentFilePath = audioEditorViewModel.filePath;
    if (currentFilePath.isEmpty) {
      return;
    }
    if (!state.isTrimmed &&
        state.originalFilePath == currentFilePath &&
        state.duration == duration) {
      return;
    }
    if (state.isTrimmed && state.trimmedFilePath == currentFilePath) {
      return;
    }
    state = TrimState(
      duration: duration,
      originalDuration: duration,
      start: Duration.zero,
      end: duration,
      isProcessing: false,
      isTrimmed: false,
      originalFilePath: currentFilePath,
      trimmedFilePath: '',
    );
  }

  void setStart(Duration position) {
    if (state.isProcessing) {
      return;
    }
    final clampedPosition = _clampPosition(position);
    if (clampedPosition >= state.end) {
      return;
    }
    state = state.copyWith(start: clampedPosition);
  }

  void setEnd(Duration position) {
    if (state.isProcessing) {
      return;
    }
    final clampedPosition = _clampPosition(position);
    if (clampedPosition <= state.start) {
      return;
    }
    state = state.copyWith(end: clampedPosition);
  }

  Future<void> cancelAll() async {
    if (state.isProcessing) {
      return;
    }
    final audioEditorViewModel = ref.read(
      audioEditorViewModelProvider.notifier,
    );
    final currentFilePath = audioEditorViewModel.filePath;
    final originalFilePath = state.originalFilePath;
    if (originalFilePath.isEmpty) {
      reset();
      audioEditorViewModel.clearActiveToolRange();
      audioEditorViewModel.setHasUnsavedChanges(false);
      return;
    }
    try {
      if (currentFilePath != originalFilePath &&
          await File(originalFilePath).exists()) {
        await audioEditorViewModel.updateCurrentAudio(
          processedFilePath: originalFilePath,
        );
      }
      state = state.copyWith(
        isProcessing: false,
        duration: state.originalDuration,
        start: Duration.zero,
        end: state.originalDuration,
        isTrimmed: false,
        trimmedFilePath: '',
      );
      audioEditorViewModel.clearActiveToolRange();
      audioEditorViewModel.setHasUnsavedChanges(false);
    } catch (e) {
      state = state.copyWith(isProcessing: false);
    }
  }

  void reset() {
    if (state.isProcessing) {
      return;
    }
    if (state.duration <= Duration.zero) {
      return;
    }
    state = state.copyWith(start: Duration.zero, end: state.duration);
  }

  Future<void> trim() async {
    if (!state.canTrim) {
      return;
    }
    final audioEditorViewModel = ref.read(
      audioEditorViewModelProvider.notifier,
    );
    final currentFilePath = audioEditorViewModel.filePath;
    if (currentFilePath.isEmpty) {
      return;
    }
    state = state.copyWith(isProcessing: true);
    String? outputPath;
    try {
      outputPath = await tempFileService.createOutputPath(
        currentFilePath,
        'trim',
      );
      final startSeconds = formatSeconds(state.start);
      final endSeconds = formatSeconds(state.end);
      final trimExpression =
          'atrim=$startSeconds:$endSeconds,'
          'asetpts=PTS-STARTPTS';
      final arguments = [
        '-y',
        '-i',
        currentFilePath,
        '-af',
        trimExpression,
        ...AudioCodecUtils.arguments(currentFilePath),
        outputPath,
      ];
      final session = await FFmpegKit.executeWithArguments(arguments);
      final returnCode = await session.getReturnCode();
      if (!ReturnCode.isSuccess(returnCode)) {
        final output = await session.getOutput();
        await tempFileService.deleteIfExists(outputPath);
        throw Exception(
          'FFmpeg trim audio failed.'
          '${output == null || output.isEmpty ? '' : '\n$output'}',
        );
      }
      final outputFile = File(outputPath);
      if (!await outputFile.exists()) {
        throw Exception('Trimmed audio file was not created.');
      }
      final trimmedDuration = state.trimmedDuration;
      await audioEditorViewModel.updateCurrentAudio(
        processedFilePath: outputPath,
      );
      state = state.copyWith(
        isProcessing: false,
        isTrimmed: true,
        trimmedFilePath: outputPath,
        duration: trimmedDuration,
        start: Duration.zero,
        end: trimmedDuration,
      );
      audioEditorViewModel.setActiveToolRange(
        AudioToolRange(
          start: state.start,
          end: state.end,
          toolType: AudioEditToolType.trim,
        ),
      );
      //audioEditorViewModel.clearActiveToolRange();
      audioEditorViewModel.setHasUnsavedChanges(true);
    } catch (e) {
      if (outputPath != null) {
        await tempFileService.deleteIfExists(outputPath);
      }
      state = state.copyWith(isProcessing: false);
    }
  }

  Future<void> restore() async {
    if (state.isProcessing || !state.isTrimmed) {
      return;
    }
    final audioEditorViewModel = ref.read(
      audioEditorViewModelProvider.notifier,
    );
    final currentFilePath = audioEditorViewModel.filePath;
    final originalFilePath = state.originalFilePath;
    if (currentFilePath.isEmpty || originalFilePath.isEmpty) {
      return;
    }
    if (!await File(originalFilePath).exists()) {
      return;
    }
    state = state.copyWith(isProcessing: true);
    try {
      await audioEditorViewModel.updateCurrentAudio(
        processedFilePath: originalFilePath,
      );
      state = state.copyWith(
        isProcessing: false,
        duration: state.originalDuration,
        start: Duration.zero,
        end: state.originalDuration,
        isTrimmed: false,
        trimmedFilePath: '',
      );
      audioEditorViewModel.clearActiveToolRange();
      audioEditorViewModel.setHasUnsavedChanges(false);
    } catch (e) {
      state = state.copyWith(isProcessing: false);
    }
  }

  Duration _clampPosition(Duration position) {
    if (position < Duration.zero) {
      return Duration.zero;
    }
    if (position > state.duration) {
      return state.duration;
    }
    return position;
  }
}
