class CutState {
  final Duration duration;
  final Duration originalDuration;
  final Duration start;
  final Duration end;
  final bool isProcessing;
  final bool isCut;
  final String originalFilePath;
  final String cutFilePath;

  const CutState({
    this.duration = Duration.zero,
    this.originalDuration = Duration.zero,
    this.start = Duration.zero,
    this.end = Duration.zero,
    this.isProcessing = false,
    this.isCut = false,
    this.originalFilePath = '',
    this.cutFilePath = '',
  });

  CutState copyWith({
    Duration? duration,
    Duration? originalDuration,
    Duration? start,
    Duration? end,
    bool? isProcessing,
    bool? isCut,
    String? originalFilePath,
    String? cutFilePath,
  }) {
    return CutState(
      duration: duration ?? this.duration,
      originalDuration: originalDuration ?? this.originalDuration,
      start: start ?? this.start,
      end: end ?? this.end,
      isProcessing: isProcessing ?? this.isProcessing,
      isCut: isCut ?? this.isCut,
      originalFilePath: originalFilePath ?? this.originalFilePath,
      cutFilePath: cutFilePath ?? this.cutFilePath,
    );
  }

  /// Duration of the audio AFTER removing the selected [start, end] range
  /// (the opposite of trim's "kept" duration).
  Duration get remainingDuration {
    final removed = end - start;
    final result = duration - removed;
    return result > Duration.zero ? result : Duration.zero;
  }

  bool get hasValidRange => start < end;

  /// True only when the user actually moved a handle away from the full
  /// range — same rule as trim's hasRangeChanged.
  bool get hasRangeChanged => start > Duration.zero || end < duration;

  bool get canCut =>
      !isProcessing && !isCut && hasValidRange && hasRangeChanged;

  @override
  String toString() {
    return 'CutState('
        'duration: $duration, '
        'originalDuration: $originalDuration, '
        'start: $start, '
        'end: $end, '
        'isProcessing: $isProcessing, '
        'isCut: $isCut, '
        'originalFilePath: $originalFilePath, '
        'cutFilePath: $cutFilePath)';
  }
}