import 'package:flutter/material.dart';

import 'curve_channel.dart';

class CurveState {
  final Map<CurveChannel, List<Offset>> channels;

  final CurveChannel selectedChannel;

  final int? selectedPointIndex;

  final bool isDragging;

  /// Curve undo/redo history.
  final List<Map<CurveChannel, List<Offset>>> history;

  final int historyIndex;
  final bool isEditing;

  const CurveState({
    this.channels = const {},
    this.selectedChannel = CurveChannel.alpha,
    this.selectedPointIndex,
    this.isDragging = false,
    this.history = const [],
    this.historyIndex = -1,
    this.isEditing = false,
  });

  List<Offset> get selectedPoints {
    return channels[selectedChannel] ?? const [];
  }

  bool get canUndo {
    return historyIndex > 0;
  }

  bool get canRedo {
    return historyIndex >= 0 &&
        historyIndex < history.length - 1;
  }

   bool get hasChanges {
    return historyIndex > 0;
  }

  CurveState copyWith({
    Map<CurveChannel, List<Offset>>? channels,
    CurveChannel? selectedChannel,
    int? selectedPointIndex,
    bool clearSelectedPoint = false,
    bool? isDragging,
    List<Map<CurveChannel, List<Offset>>>? history,
    int? historyIndex,
    bool? isEditing,
  }) {
    return CurveState(
      channels: channels ?? this.channels,
      selectedChannel: selectedChannel ?? this.selectedChannel,
      selectedPointIndex: clearSelectedPoint
          ? null
          : selectedPointIndex ?? this.selectedPointIndex,
      isDragging: isDragging ?? this.isDragging,
      history: history ?? this.history,
      historyIndex: historyIndex ?? this.historyIndex,
      isEditing: isEditing ?? this.isEditing,
    );
  }
}