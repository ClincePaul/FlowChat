import 'dart:io';

import 'package:ffmpeg_kit_flutter_new_audio/ffmpeg_kit.dart';
import 'package:ffmpeg_kit_flutter_new_audio/return_code.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/merge/merge_state.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_codec_utils.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_temp_file_service.dart';

class MergeViewModel extends Notifier<MergeState> {
  final tempFileService = const AudioTempFileService();

  @override
  MergeState build() {
    return const MergeState();
  }

  // ---------------------------------------------------------------------------
  // Audio selection
  // ---------------------------------------------------------------------------

  void setAudioPicked({
    required String filePath,
    required String fileName,
  }) {
    if (state.isProcessing || state.isMerged) {
      return;
    }

    if (filePath.isEmpty) {
      return;
    }

    state = state.copyWith(
      isAudioPicked: true,
      selectedAudioPath: filePath,
      selectedAudioName: fileName,
    );
  }

  void removeSelectedAudio() {
    if (state.isProcessing || state.isMerged) {
      return;
    }

    state = state.copyWith(
      isAudioPicked: false,
      selectedAudioPath: '',
      selectedAudioName: '',
    );
  }

  void selectAudio({
    required String filePath,
    required String fileName,
  }) {
    if (state.isProcessing || state.isMerged) {
      return;
    }

    if (filePath.isEmpty) {
      return;
    }

    state = state.copyWith(
      isAudioPicked: true,
      selectedAudioPath: filePath,
      selectedAudioName: fileName,
    );
  }

  void clearSelectedAudio() {
    if (state.isProcessing || state.isMerged) {
      return;
    }

    state = state.copyWith(
      isAudioPicked: false,
      selectedAudioPath: '',
      selectedAudioName: '',
    );
  }

  // ---------------------------------------------------------------------------
  // Initialization
  // ---------------------------------------------------------------------------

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

    // Same audio and same duration are already initialized.
    if (state.duration == duration &&
        state.originalFilePath == currentFilePath) {
      return;
    }

    state = state.copyWith(
      duration: duration,
      start: Duration.zero,
      end: duration,
      isProcessing: false,
      isMerged: false,
      isAudioPicked: false,
      originalFilePath: currentFilePath,
      selectedAudioPath: '',
      selectedAudioName: '',
    );
  }

  // ---------------------------------------------------------------------------
  // Merge
  // ---------------------------------------------------------------------------

  Future<void> mergeAtStart() async {
    await _merge(atStart: true);
  }

  Future<void> mergeAtEnd() async {
    await _merge(atStart: false);
  }

  Future<void> _merge({
    required bool atStart,
  }) async {
    if (state.isProcessing || state.isMerged) {
      return;
    }

    if (!state.hasAudio) {
      return;
    }

    final audioEditorViewModel = ref.read(
      audioEditorViewModelProvider.notifier,
    );

    final currentFilePath = audioEditorViewModel.filePath;

    if (currentFilePath.isEmpty) {
      return;
    }

    final selectedAudioPath = state.selectedAudioPath;

    final selectedAudioFile = File(selectedAudioPath);
    final currentAudioFile = File(currentFilePath);

    if (!await selectedAudioFile.exists()) {
      return;
    }

    if (!await currentAudioFile.exists()) {
      return;
    }

    // Remember the exact audio that existed before merging.
    state = state.copyWith(
      isProcessing: true,
      originalFilePath: currentFilePath,
    );

    String? outputPath;

    try {
      outputPath = await tempFileService.createOutputPath(
        currentFilePath,
        atStart ? 'merge_start' : 'merge_end',
      );

      final arguments = [
        '-y',
        '-i',
        currentFilePath,
        '-i',
        selectedAudioPath,
        '-filter_complex',
        atStart
            ? '[1:a][0:a]concat=n=2:v=0:a=1[out]'
            : '[0:a][1:a]concat=n=2:v=0:a=1[out]',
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
          'FFmpeg merge failed.'
          '${output == null || output.isEmpty ? '' : '\n$output'}',
        );
      }

      final outputFile = File(outputPath);

      if (!await outputFile.exists()) {
        throw Exception(
          'Merged audio file was not created.',
        );
      }

      // Replace the current editor audio with the merged file.
      await audioEditorViewModel.updateCurrentAudio(
        processedFilePath: outputPath,
      );

      state = state.copyWith(
        isProcessing: false,
        isMerged: true,
        isAudioPicked: true,
      );

      audioEditorViewModel.setHasUnsavedChanges(true);
    } catch (e) {
      if (outputPath != null) {
        await tempFileService.deleteIfExists(outputPath);
      }

      state = state.copyWith(
        isProcessing: false,
        isMerged: false,
        originalFilePath: '',
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Restore
  // ---------------------------------------------------------------------------

  Future<void> restore() async {
    if (state.isProcessing || !state.isMerged) {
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

    final originalFile = File(originalFilePath);

    if (!await originalFile.exists()) {
      return;
    }

    state = state.copyWith(
      isProcessing: true,
    );

    try {
      await audioEditorViewModel.updateCurrentAudio(
        processedFilePath: originalFilePath,
      );

      state = state.copyWith(
        isProcessing: false,
        start: Duration.zero,
        end: state.duration,
        isMerged: false,
        isAudioPicked: false,
        originalFilePath: '',
        selectedAudioPath: '',
        selectedAudioName: '',
      );

      audioEditorViewModel.setHasUnsavedChanges(false);
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
      );
    }
  }

// ---------------------------------------------------------------------------
// Cancel / Discard
// ---------------------------------------------------------------------------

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
    // Restore the original audio if the merge changed the editor audio.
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
      isMerged: false,
      isAudioPicked: false,
      originalFilePath: '',
      selectedAudioPath: '',
      selectedAudioName: '',
    );

    // Remove the merge state/range from the progress bar.
    audioEditorViewModel.clearActiveToolRange();

    // Discard means this change is no longer unsaved.
    audioEditorViewModel.setHasUnsavedChanges(false);
  } catch (e) {
    state = state.copyWith(
      isProcessing: false,
    );
  }
}
 
  // ---------------------------------------------------------------------------
  // Reset
  // ---------------------------------------------------------------------------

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
      isProcessing: false,
      isMerged: false,
      isAudioPicked: false,
      originalFilePath: '',
      selectedAudioPath: '',
      selectedAudioName: '',
    );
  }
}