import 'package:flowchat/features/media/image_editor/domain/entity/edit_curve_preset_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'curve_channel.dart';
import 'curve_state.dart';

class CurveViewModel extends Notifier<CurveState> {
  @override
  CurveState build() {
    final channels = _createDefaultChannels();

    return CurveState(
      channels: channels,
      selectedChannel: CurveChannel.alpha,
      history: [_copyChannels(channels)],
      historyIndex: 0,
    );
  }

  // ==========================================================================
  // DEFAULT CHANNELS
  // ==========================================================================

  Map<CurveChannel, List<Offset>> _createDefaultChannels() {
    const defaultPoints = [
      Offset(0.0, 0.0),
      Offset(0.25, 0.25),
      Offset(0.5, 0.5),
      Offset(0.75, 0.75),
      Offset(1.0, 1.0),
    ];

    return {
      CurveChannel.red: List<Offset>.from(defaultPoints),
      CurveChannel.green: List<Offset>.from(defaultPoints),
      CurveChannel.blue: List<Offset>.from(defaultPoints),
      CurveChannel.alpha: List<Offset>.from(defaultPoints),
    };
  }

  // ==========================================================================
  // CHANNEL
  // ==========================================================================

  void selectChannel(CurveChannel channel) {
    state = state.copyWith(
      selectedChannel: channel,
      clearSelectedPoint: true,
      isDragging: false,
    );
  }

  // ==========================================================================
  // POINT SELECTION
  // ==========================================================================

  void selectPoint(int index) {
    state = state.copyWith(selectedPointIndex: index, isDragging: true);
  }

  void clearSelectedPoint() {
    state = state.copyWith(clearSelectedPoint: true, isDragging: false);
  }

  // ==========================================================================
  // UPDATE POINT
  // ==========================================================================

  void updatePoint({required int index, required Offset position}) {
    final currentPoints = state.channels[state.selectedChannel];

    if (currentPoints == null) return;

    if (index < 0 || index >= currentPoints.length) {
      return;
    }

    final updatedPoints = List<Offset>.from(currentPoints);

    final clampedPosition = Offset(
      position.dx.clamp(0.0, 1.0),
      position.dy.clamp(0.0, 1.0),
    );

    updatedPoints[index] = clampedPosition;

    final updatedChannels = _copyChannels(state.channels);

    updatedChannels[state.selectedChannel] = updatedPoints;

    state = state.copyWith(
      channels: updatedChannels,
      selectedPointIndex: index,
      isDragging: true,
      isEditing: true,
    );
  }

  // ==========================================================================
  // DRAG END
  // ==========================================================================

  void endDragging() {
    if (!state.isDragging) {
      return;
    }

    final history = List<Map<CurveChannel, List<Offset>>>.from(state.history);

    /// Remove redo states.
    if (state.historyIndex < history.length - 1) {
      history.removeRange(state.historyIndex + 1, history.length);
    }

    history.add(_copyChannels(state.channels));

    state = state.copyWith(
      history: history,
      historyIndex: history.length - 1,
      isDragging: false,
    );
  }

  // ==========================================================================
  // UNDO
  // ==========================================================================

  // void undo() {
  //   if (!state.canUndo) {
  //     return;
  //   }

  //   final newIndex = state.historyIndex - 1;

  //   state = state.copyWith(
  //     channels: _copyChannels(state.history[newIndex]),
  //     historyIndex: newIndex,
  //     clearSelectedPoint: true,
  //     isDragging: false,
  //   );
  // }
  void undo() {
    if (!state.canUndo) {
      return;
    }

    final newIndex = state.historyIndex - 1;

    state = state.copyWith(
      channels: _copyChannels(state.history[newIndex]),
      historyIndex: newIndex,
      clearSelectedPoint: true,
      isDragging: false,

      // Still editing if we are not back at the original state.
      isEditing: newIndex > 0,
    );
  }

  // ==========================================================================
  // REDO
  // ==========================================================================

  // void redo() {
  //   if (!state.canRedo) {
  //     return;
  //   }

  //   final newIndex = state.historyIndex + 1;

  //   state = state.copyWith(
  //     channels: _copyChannels(state.history[newIndex]),
  //     historyIndex: newIndex,
  //     clearSelectedPoint: true,
  //     isDragging: false,
  //   );
  // }

  void redo() {
    if (!state.canRedo) {
      return;
    }

    final newIndex = state.historyIndex + 1;

    state = state.copyWith(
      channels: _copyChannels(state.history[newIndex]),
      historyIndex: newIndex,
      clearSelectedPoint: true,
      isDragging: false,

      // Any history state after the initial state is a curve edit.
      isEditing: newIndex > 0,
    );
  }

  void reset() {
    final channels = _createDefaultChannels();

    state = state.copyWith(
      channels: channels,
      history: [_copyChannels(channels)],
      historyIndex: 0,
      clearSelectedPoint: true,
      isDragging: false,
      isEditing: false,
    );
  }

  // ==========================================================================
  // COPY
  // ==========================================================================

  Map<CurveChannel, List<Offset>> _copyChannels(
    Map<CurveChannel, List<Offset>> source,
  ) {
    return {
      for (final entry in source.entries)
        entry.key: List<Offset>.from(entry.value),
    };
  }

  void applyPreset(CurvePresetEntity preset) {
    final channels = {
      CurveChannel.red: [
        for (final point in preset.red) Offset(point.x, point.y),
      ],
      CurveChannel.green: [
        for (final point in preset.green) Offset(point.x, point.y),
      ],
      CurveChannel.blue: [
        for (final point in preset.blue) Offset(point.x, point.y),
      ],
      CurveChannel.alpha: [
        for (final point in preset.alpha) Offset(point.x, point.y),
      ],
    };

    final history = List<Map<CurveChannel, List<Offset>>>.from(state.history);

    // Remove redo states when a new preset is applied.
    if (state.historyIndex < history.length - 1) {
      history.removeRange(state.historyIndex + 1, history.length);
    }

    history.add(_copyChannels(channels));

    state = state.copyWith(
      channels: channels,
      history: history,
      historyIndex: history.length - 1,
      clearSelectedPoint: true,
      isDragging: false,

      // IMPORTANT:
      // User has entered/started curve editing.
      isEditing: true,
    );
  }

  void startEditing() {
    state = state.copyWith(isEditing: true);
  }

  void finishEditing() {
    state = state.copyWith(isEditing: false);
  }

  void discardEditing() {
    final channels = _createDefaultChannels();

    state = state.copyWith(
      channels: channels,
      history: [_copyChannels(channels)],
      historyIndex: 0,
      clearSelectedPoint: true,
      isDragging: false,
      isEditing: false,
    );
  }

  void discardUndoneChanges() {
    if (state.history.isEmpty) {
      return;
    }

    // Keep only the currently active curve state.
    final currentChannels = _copyChannels(state.history[state.historyIndex]);

    state = state.copyWith(
      channels: currentChannels,
      history: [currentChannels],
      historyIndex: 0,
      clearSelectedPoint: true,
      isDragging: false,
      isEditing: false,
    );
  }
}
