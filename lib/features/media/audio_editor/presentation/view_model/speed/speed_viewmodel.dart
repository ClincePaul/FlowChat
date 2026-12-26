import 'dart:io';
import 'package:ffmpeg_kit_flutter_new_audio/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new_audio/return_code.dart';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_edit_tool_type.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_tool_range_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/speed/speed_state.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_codec_utils.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_temp_file_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SpeedViewModel extends Notifier<SpeedState> {
  @override
  SpeedState build() {
    return const SpeedState();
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
    if (state.duration == duration) {
      return;
    }
    state = state.copyWith(
      duration: duration,
      start: Duration.zero,
      end: duration,
      speed: 1.0,
      isProcessing: false,
      isSpeedChanged: false,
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
    final originalFilePath = audioEditorViewModel.originalFilePath;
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
        speed: 1.0,
        isSpeedChanged: false,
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
      speed: 1.0,
      isSpeedChanged: false,
    );
  }

  Future<void> changeSpeed(double speed) async {
    if (state.isProcessing || state.isSpeedChanged) {
      return;
    }

    if (speed < 0.25 || speed > 4.0) {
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

    final isFullRange =
        state.start == Duration.zero && state.end == state.duration;

    final selectedStart = state.start;
    final selectedEnd = state.end;
    final selectedDuration = selectedEnd - selectedStart;

    state = state.copyWith(isProcessing: true);
    String? outputPath;
    try {
      const tempFileService = AudioTempFileService();
      outputPath = await tempFileService.createOutputPath(
        currentFilePath,
        'speed',
      );
      final startSeconds = _formatSeconds(state.start);
      final endSeconds = _formatSeconds(state.end);
      final arguments = [
        '-y',
        '-i',
        currentFilePath,
        '-filter_complex',
        _speedFilter(
          speed: speed,
          startSeconds: startSeconds,
          endSeconds: endSeconds,
        ),
        '-map',
        '[out]',
        ...AudioCodecUtils.arguments(currentFilePath),
        outputPath,
      ];
      final session = await FFmpegKit.executeWithArguments(arguments);
      final returnCode = await session.getReturnCode();
      if (!ReturnCode.isSuccess(returnCode)) {
        final output = await session.getOutput();
        await tempFileService.deleteIfExists(outputPath);
        throw Exception(
          'FFmpeg speed change failed.'
          '${output == null || output.isEmpty ? '' : '\n$output'}',
        );
      }
      final outputFile = File(outputPath);
      if (!await outputFile.exists()) {
        throw Exception('Speed changed audio file was not created.');
      }
      await audioEditorViewModel.updateCurrentAudio(
        processedFilePath: outputPath,
      );
      final updatedDuration = audioEditorViewModel.state.duration;

      final Duration indicatorEnd;

      if (isFullRange) {
        indicatorEnd = updatedDuration;
      } else {
        final newSelectedDuration = Duration(
          microseconds: (selectedDuration.inMicroseconds / speed).round(),
        );

        indicatorEnd = selectedStart + newSelectedDuration;
      }

      state = state.copyWith(
        isProcessing: false,
        speed: speed,
        isSpeedChanged: true,
      );

      audioEditorViewModel.setActiveToolRange(
        AudioToolRange(
          start: selectedStart,
          end: indicatorEnd,
          toolType: AudioEditToolType.speed,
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
    if (state.isProcessing || !state.isSpeedChanged) {
      return;
    }
    final audioEditorViewModel = ref.read(
      audioEditorViewModelProvider.notifier,
    );
    final currentFilePath = audioEditorViewModel.filePath;
    final originalFilePath = audioEditorViewModel.originalFilePath;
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
        speed: 1.0,
        isSpeedChanged: false,
      );
      audioEditorViewModel.clearActiveToolRange();
      audioEditorViewModel.setHasUnsavedChanges(false);
    } catch (e) {
      state = state.copyWith(isProcessing: false);
    }
  }

  String _speedFilter({
    required double speed,
    required String startSeconds,
    required String endSeconds,
  }) {
    final speedFilter = _atempoFilter(speed);

    return '''
[0:a]
atrim=start=0:end=$startSeconds,
asetpts=PTS-STARTPTS[a0];

[0:a]
atrim=start=$startSeconds:end=$endSeconds,
asetpts=PTS-STARTPTS,
$speedFilter[a1];

[0:a]
atrim=start=$endSeconds,
asetpts=PTS-STARTPTS[a2];

[a0][a1][a2]
concat=n=3:v=0:a=1[out]
'''
        .replaceAll('\n', '')
        .replaceAll(' ', '');
  }

  String _atempoFilter(double speed) {
    if (speed == 1.0) {
      return 'atempo=1.0';
    }

    if (speed == 2.0) {
      return 'atempo=2.0';
    }

    if (speed == 3.0) {
      return 'atempo=2.0,atempo=1.5';
    }

    if (speed == 4.0) {
      return 'atempo=2.0,atempo=2.0';
    }

    if (speed == 0.5) {
      return 'atempo=0.5';
    }

    if (speed == 1 / 3) {
      return 'atempo=0.5,atempo=0.6666667';
    }

    if (speed == 0.25) {
      return 'atempo=0.5,atempo=0.5';
    }

    return 'atempo=$speed';
  }

  String _formatSeconds(Duration duration) {
    return (duration.inMilliseconds / 1000).toStringAsFixed(3);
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
