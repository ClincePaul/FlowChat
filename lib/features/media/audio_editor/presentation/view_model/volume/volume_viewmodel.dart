import 'dart:io';
import 'package:flowchat/features/media/audio_editor/presentation/providers/audio_editor_providers.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_edit_tool_type.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/audio_editor_tool_range_state.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/viewmodel_helper.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_processing_service.dart';
import 'package:flowchat/features/media/audio_editor/presentation/view_model/volume/volume_state.dart';
import 'package:flowchat/features/media/audio_editor/utils/audio_temp_file_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class VolumeViewModel extends Notifier<VolumeState> {
  final VolumeProcessingService _processingService =
      const VolumeProcessingService();

  final Map<String, VolumeRangeValues> _rangeValues = {};

  @override
  VolumeState build() {
    return const VolumeState();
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
      volume: 0.75,
      leftVolume: 1.0,
      rightVolume: 1.0,
      balance: 0.5,
      stereoWidth: 1.0,
      compressor: 0.0,
      bass: 0.5,
      treble: 0.5,
      isNormalized: false,
      isVolumeChanged: false,
      originalFilePath: currentFilePath,
    );
  }

  void setRange({required Duration start, required Duration end}) {
    if (state.isProcessing) {
      return;
    }
    final clampedStart = clampPosition(start, state);
    final clampedEnd = clampPosition(end, state);
    if (clampedStart >= clampedEnd) {
      return;
    }
    final key = rangeKey(clampedStart, clampedEnd);
    final values = _rangeValues[key];
    state = state.copyWith(
      start: clampedStart,
      end: clampedEnd,
      volume: values?.volume ?? 0.75,
      leftVolume: values?.leftVolume ?? 1.0,
      rightVolume: values?.rightVolume ?? 1.0,
      balance: values?.balance ?? 0.5,
      stereoWidth: values?.stereoWidth ?? 1.0,
      compressor: values?.compressor ?? 0.0,
      bass: values?.bass ?? 0.5,
      treble: values?.treble ?? 0.5,
      isNormalized: values?.isNormalized ?? false,
    );
  }

  void setStart(Duration position) {
    if (state.isProcessing) {
      return;
    }
    final clampedPosition = clampPosition(position, state);
    if (clampedPosition >= state.end) {
      return;
    }
    setRange(start: clampedPosition, end: state.end);
  }

  void setEnd(Duration position) {
    if (state.isProcessing) {
      return;
    }
    final clampedPosition = clampPosition(position, state);
    if (clampedPosition <= state.start) {
      return;
    }
    setRange(start: state.start, end: clampedPosition);
  }

  void setVolume(double value) {
    if (state.isProcessing) {
      return;
    }
    state = state.copyWith(volume: clamp(value, 0.0, 2.0), isNormalized: false);
    _saveCurrentRangeValues();
  }

  void setLeftVolume(double value) {
    if (state.isProcessing) {
      return;
    }
    state = state.copyWith(
      leftVolume: clamp(value, 0.0, 2.0),
      isNormalized: false,
    );
    _saveCurrentRangeValues();
  }

  void setRightVolume(double value) {
    if (state.isProcessing) {
      return;
    }
    state = state.copyWith(
      rightVolume: clamp(value, 0.0, 2.0),
      isNormalized: false,
    );
    _saveCurrentRangeValues();
  }

  void setBalance(double value) {
    if (state.isProcessing) {
      return;
    }
    state = state.copyWith(
      balance: clamp(value, 0.0, 1.0),
      isNormalized: false,
    );
    _saveCurrentRangeValues();
  }

  void setStereoWidth(double value) {
    if (state.isProcessing) {
      return;
    }
    state = state.copyWith(
      stereoWidth: clamp(value, 0.0, 2.0),
      isNormalized: false,
    );
    _saveCurrentRangeValues();
  }

  void setCompressor(double value) {
    if (state.isProcessing) {
      return;
    }
    state = state.copyWith(
      compressor: clamp(value, 0.0, 1.0),
      isNormalized: false,
    );
    _saveCurrentRangeValues();
  }

  void setBass(double value) {
    if (state.isProcessing) {
      return;
    }
    state = state.copyWith(bass: clamp(value, 0.0, 1.0), isNormalized: false);
    _saveCurrentRangeValues();
  }

  void setTreble(double value) {
    if (state.isProcessing) {
      return;
    }
    state = state.copyWith(treble: clamp(value, 0.0, 1.0), isNormalized: false);
    _saveCurrentRangeValues();
  }

  void setNormalized(bool value) {
    if (state.isProcessing) {
      return;
    }
    state = state.copyWith(isNormalized: value);
    _saveCurrentRangeValues();
  }

  Future<void> normalize() async {
    if (state.isProcessing || !state.hasValidRange) {
      return;
    }
    final audioEditorViewModel = ref.read(
      audioEditorViewModelProvider.notifier,
    );
    final currentFilePath = audioEditorViewModel.filePath;
    if (currentFilePath.isEmpty) {
      return;
    }
    state = state.copyWith(isProcessing: true, isNormalized: true);
    String? outputPath;
    try {
      const tempFileService = AudioTempFileService();
      outputPath = await tempFileService.createOutputPath(
        currentFilePath,
        'volume',
      );
      await _processingService.process(
        inputPath: currentFilePath,
        outputPath: outputPath,
        start: state.start,
        end: state.end,
        totalDuration: state.duration,
        volume: state.volume,
        leftVolume: state.leftVolume,
        rightVolume: state.rightVolume,
        balance: state.balance,
        stereoWidth: state.stereoWidth,
        compressor: state.compressor,
        bass: state.bass,
        treble: state.treble,
        normalize: true,
      );
      await audioEditorViewModel.updateCurrentAudio(
        processedFilePath: outputPath,
      );
      audioEditorViewModel.setActiveToolRange(
        AudioToolRange(
          start: state.start,
          end: state.end,
          toolType: AudioEditToolType.volume,
        ),
      );
      audioEditorViewModel.setHasUnsavedChanges(true);
      _saveCurrentRangeValues();
      state = state.copyWith(
        isProcessing: false,
        isNormalized: true,
        isVolumeChanged: true,
      );
    } catch (e) {
      if (outputPath != null) {
        await tempFileService.deleteIfExists(outputPath);
      }
      state = state.copyWith(isProcessing: false, isNormalized: false);
    }
  }

  Future<void> apply() async {
    if (state.isProcessing || !state.hasChanges || !state.hasValidRange) {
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
        'volume',
      );
      await _processingService.process(
        inputPath: currentFilePath,
        outputPath: outputPath,
        start: state.start,
        end: state.end,
        volume: state.volume,
        leftVolume: state.leftVolume,
        rightVolume: state.rightVolume,
        balance: state.balance,
        stereoWidth: state.stereoWidth,
        compressor: state.compressor,
        bass: state.bass,
        treble: state.treble,
        normalize: state.isNormalized,
        totalDuration: state.duration,
      );
      await audioEditorViewModel.updateCurrentAudio(
        processedFilePath: outputPath,
      );
      audioEditorViewModel.setActiveToolRange(
        AudioToolRange(
          start: state.start,
          end: state.end,
          toolType: AudioEditToolType.volume,
        ),
      );
      audioEditorViewModel.setHasUnsavedChanges(true);
      state = state.copyWith(isProcessing: false, isVolumeChanged: true);
    } catch (e) {
      if (outputPath != null) {
        await tempFileService.deleteIfExists(outputPath);
      }
      state = state.copyWith(isProcessing: false);
    }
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
      reset();
      audioEditorViewModel.clearActiveToolRange();
      audioEditorViewModel.setHasUnsavedChanges(false);
    } catch (e) {
      state = state.copyWith(
        isProcessing: false,
        start: Duration.zero,
        end: state.duration,
        isVolumeChanged: false,
      );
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
      volume: 0.75,
      leftVolume: 1.0,
      rightVolume: 1.0,
      balance: 0.5,
      stereoWidth: 1.0,
      compressor: 0.0,
      bass: 0.5,
      treble: 0.5,
      isNormalized: false,
      isVolumeChanged: false,
    );
  }

  Future<void> restore() async {
    if (state.isProcessing || !state.isVolumeChanged) {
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
        volume: 0.75,
        leftVolume: 1.0,
        rightVolume: 1.0,
        balance: 0.5,
        stereoWidth: 1.0,
        compressor: 0.0,
        bass: 0.5,
        treble: 0.5,
        isNormalized: false,
        isVolumeChanged: false,
      );
      audioEditorViewModel.clearActiveToolRange();
      audioEditorViewModel.setHasUnsavedChanges(false);
    } catch (e) {
      state = state.copyWith(isProcessing: false);
    }
  }

  void _saveCurrentRangeValues() {
    if (!state.hasValidRange) {
      return;
    }
    _rangeValues[rangeKey(state.start, state.end)] = VolumeRangeValues(
      volume: state.volume,
      leftVolume: state.leftVolume,
      rightVolume: state.rightVolume,
      balance: state.balance,
      stereoWidth: state.stereoWidth,
      compressor: state.compressor,
      bass: state.bass,
      treble: state.treble,
      isNormalized: state.isNormalized,
    );
  }
}
