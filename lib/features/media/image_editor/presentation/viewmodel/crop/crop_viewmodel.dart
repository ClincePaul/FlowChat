import 'dart:ui';

import 'package:flowchat/features/media/image_editor/domain/entity/crop_preset_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/history_provider.dart';
import '../history/history_action.dart';
import 'crop_state.dart';

enum CropHandle { topLeft, topRight, bottomLeft, bottomRight }

class CropViewModel extends Notifier<CropState> {
  final List<CropState> _history = [const CropState()];
  int _currentIndex = 0;

  @override
  CropState build() {
    const initial = CropState();
    _history
      ..clear()
      ..add(initial);
    _currentIndex = 0;
    return initial;
  }



  void _updateState(CropState newState, HistoryActionType actionType) {
    if (_currentIndex < _history.length - 1) {
      _history.removeRange(_currentIndex + 1, _history.length);
    }
    _history.add(newState);
    _currentIndex = _history.length - 1;
    state = newState;
    _pushHistory(actionType);
  }

  // ==========================================================================
  // FLIP
  // ==========================================================================

  void flipHorizontal() {
    final newState = state.copyWith(
      flipHorizontal: !state.flipHorizontal,
      activeButton: CropActiveButton.flip,
    );
    _updateState(newState, HistoryActionType.flip);
  }

  void flipVertical() {
    final newState = state.copyWith(
      flipVertical: !state.flipVertical,
      activeButton: CropActiveButton.flip,
    );
    _updateState(newState, HistoryActionType.flip);
  }

  // ==========================================================================
  // ROTATE
  // ==========================================================================

  void rotateClockwise() {
    final newState = state.copyWith(
      rotationQuarterTurns: (state.rotationQuarterTurns + 1) % 4,
      activeButton: CropActiveButton.rotateRight,
    );
    _updateState(newState, HistoryActionType.rotate);
  }

  void rotateCounterClockwise() {
    final newState = state.copyWith(
      rotationQuarterTurns: (state.rotationQuarterTurns + 3) % 4,
      activeButton: CropActiveButton.rotateLeft,
    );
    _updateState(newState, HistoryActionType.rotate);
  }


  void selectPreset(CropPresetEntity preset) {
  final imageAspectRatio = state.imageAspectRatio;

  // Original / free crop
  if (preset.aspectRatio == null) {
    final newState = state.copyWith(
      selectedPreset: preset,
      activeButton: CropActiveButton.crop,
      cropRect: const Rect.fromLTRB(0, 0, 1, 1),
    );

    _updateState(newState, HistoryActionType.crop);
    return;
  }

  // We cannot calculate a proper aspect crop
  // until the image aspect ratio is available.
  if (imageAspectRatio == null || imageAspectRatio <= 0) {
    final newState = state.copyWith(
      selectedPreset: preset,
      activeButton: CropActiveButton.crop,
    );

    _updateState(newState, HistoryActionType.crop);
    return;
  }

  final cropRect = _createCenteredCropRect(
    imageAspectRatio: imageAspectRatio,
    cropAspectRatio: preset.aspectRatio!,
  );

  final newState = state.copyWith(
    selectedPreset: preset,
    cropRect: cropRect,
    activeButton: CropActiveButton.crop,
  );

  _updateState(newState, HistoryActionType.crop);
}


  Rect _createCenteredCropRect({
    required double imageAspectRatio,
    required double cropAspectRatio,
  }) {
    double width;
    double height;

    if (imageAspectRatio > cropAspectRatio) {
      height = 1.0;
      width = cropAspectRatio / imageAspectRatio;
    } else {
      width = 1.0;
      height = imageAspectRatio / cropAspectRatio;
    }

    final left = (1.0 - width) / 2;
    final top = (1.0 - height) / 2;

    return Rect.fromLTWH(left, top, width, height);
  }

  void resizeCrop(CropHandle handle, Offset delta, Size imageSize) {
    final dx = delta.dx / imageSize.width;
    final dy = delta.dy / imageSize.height;

    Rect rect = state.cropRect;

    switch (handle) {
      case CropHandle.topLeft:
        rect = Rect.fromLTRB(
          (rect.left + dx).clamp(0.0, rect.right - 0.05),
          (rect.top + dy).clamp(0.0, rect.bottom - 0.05),
          rect.right,
          rect.bottom,
        );
        break;

      case CropHandle.topRight:
        rect = Rect.fromLTRB(
          rect.left,
          (rect.top + dy).clamp(0.0, rect.bottom - 0.05),
          (rect.right + dx).clamp(rect.left + 0.05, 1.0),
          rect.bottom,
        );
        break;

      case CropHandle.bottomLeft:
        rect = Rect.fromLTRB(
          (rect.left + dx).clamp(0.0, rect.right - 0.05),
          rect.top,
          rect.right,
          (rect.bottom + dy).clamp(rect.top + 0.05, 1.0),
        );
        break;

      case CropHandle.bottomRight:
        rect = Rect.fromLTRB(
          rect.left,
          rect.top,
          (rect.right + dx).clamp(rect.left + 0.05, 1.0),
          (rect.bottom + dy).clamp(rect.top + 0.05, 1.0),
        );
        break;
    }

    state = state.copyWith(cropRect: rect);
  }

  void updateCropRect(Rect rect) {
    state = state.copyWith(cropRect: rect);
  }

  void finishCropResize() {
    _pushHistory(HistoryActionType.crop);
  }

  void setImageAspectRatio(double aspectRatio) {
    if (state.imageAspectRatio == aspectRatio) {
      return;
    }

    state = state.copyWith(imageAspectRatio: aspectRatio);
  }

  void undo(HistoryActionType type) {
    if (_currentIndex > 0) {
      _currentIndex--;
      state = _history[_currentIndex];
    }
  }

  void redo(HistoryActionType type) {
    if (_currentIndex < _history.length - 1) {
      _currentIndex++;
      state = _history[_currentIndex];
    }
  }

  void _pushHistory(HistoryActionType type) {
    ref.read(historyViewModelProvider.notifier).push(type);
  }

  void reset() {
    const initial = CropState();
    _history
      ..clear()
      ..add(initial);
    _currentIndex = 0;
    state = initial;
  }
}
