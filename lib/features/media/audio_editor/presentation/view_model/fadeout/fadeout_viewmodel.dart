import 'dart:io';
import 'package:ffmpeg_kit_flutter_new_audio/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new_audio/return_code.dart';
import 'package:flowchat/core/utils/formatters/time_duration_formater.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_edit_tool_type.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_tool_range_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/fadeout/fadeout_state.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_codec_utils.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_temp_file_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FadeOutViewModel extends Notifier<FadeOutState> {
  @override
  FadeOutState build() {
    return const FadeOutState();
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
    if (state.duration == duration &&
        state.originalFilePath == currentFilePath) {
      return;
    }
    state = state.copyWith(
      duration: duration,
      start: Duration.zero,
      end: duration,
      isProcessing: false,
      isFaded: false,
      originalFilePath: currentFilePath,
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
        start: Duration.zero,
        end: state.duration,
        isFaded: false,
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
    state = state.copyWith(
      start: Duration.zero,
      end: state.duration,
      isFaded: false,
    );
  }

  Future<void> fadeOut() async {
    if (state.isProcessing || state.isFaded) {
      return;
    }
    if (!state.hasValidRange) {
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
      const tempFileService = AudioTempFileService();
      outputPath = await tempFileService.createOutputPath(currentFilePath, 'fadeout');
      final startSeconds = formatSeconds(state.start);
      final endSeconds = formatSeconds(state.end);
      final durationSeconds = formatSeconds(state.fadeDuration);
      final fadeExpression =
          'if(lt(t\\,$startSeconds)\\,1\\,'
          'if(lt(t\\,$endSeconds)\\,'
          '($endSeconds-t)/$durationSeconds\\,1))'; // <-- changed trailing 0 to 1
      final arguments = [
        '-y',
        '-i',
        currentFilePath,
        '-af',
        'volume=eval=frame:volume=$fadeExpression',
        ...AudioCodecUtils.arguments(currentFilePath),
        outputPath,
      ];
      final session = await FFmpegKit.executeWithArguments(arguments);
      final returnCode = await session.getReturnCode();
      if (!ReturnCode.isSuccess(returnCode)) {
        final output = await session.getOutput();
         await tempFileService.deleteIfExists(outputPath);
        throw Exception(
          'FFmpeg fade out failed.'
          '${output == null || output.isEmpty ? '' : '\n$output'}',
        );
      }
      final outputFile = File(outputPath);
      if (!await outputFile.exists()) {
        throw Exception('Fade out audio file was not created.');
      }
      await audioEditorViewModel.updateCurrentAudio(
        processedFilePath: outputPath,
      );
      state = state.copyWith(isProcessing: false, isFaded: true);
      audioEditorViewModel.setActiveToolRange(
        AudioToolRange(
          start: state.start,
          end: state.end,
          toolType: AudioEditToolType.fadeOut,
        ),
      );
      audioEditorViewModel.setHasUnsavedChanges(true);
    } catch (e) {
      if (outputPath != null) {
        await tempFileService.deleteIfExists(outputPath);
      }
      state = state.copyWith(isProcessing: false);
    }
  }

  Future<void> restore() async {
    if (state.isProcessing || !state.isFaded) {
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
        start: Duration.zero,
        end: state.duration,
        isFaded: false,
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
