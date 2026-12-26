class AudioProgressBarState {
  final Duration? dragPosition;
  final bool isDragging;

  const AudioProgressBarState({
    this.dragPosition,
    this.isDragging = false,
  });

  AudioProgressBarState copyWith({
    Duration? dragPosition,
    bool? isDragging,
    bool clearDragPosition = false,
  }) {
    return AudioProgressBarState(
      dragPosition: clearDragPosition
          ? null
          : (dragPosition ?? this.dragPosition),
      isDragging: isDragging ?? this.isDragging,
    );
  }
}