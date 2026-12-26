class ReverseState {
  final Duration duration;
  final Duration start;
  final Duration end;
  final bool isProcessing;
  final bool isReversed;
  final String originalFilePath;

  const ReverseState({
    this.duration = Duration.zero,
    this.start = Duration.zero,
    this.end = Duration.zero,
    this.isProcessing = false,
    this.isReversed = false,
    this.originalFilePath = '',
  });

  ReverseState copyWith({
    Duration? duration,
    Duration? start,
    Duration? end,
    bool? isProcessing,
    bool? isReversed,
    String? originalFilePath,
  }) {
    return ReverseState(
      duration: duration ?? this.duration,
      start: start ?? this.start,
      end: end ?? this.end,
      isProcessing: isProcessing ?? this.isProcessing,
      isReversed: isReversed ?? this.isReversed,
      originalFilePath: originalFilePath ?? this.originalFilePath,
    );
  }

  bool get hasValidRange => start < end;

  @override
  String toString() {
    return 'ReverseState('
        'duration: $duration, '
        'start: $start, '
        'end: $end, '
        'isProcessing: $isProcessing, '
        'isReversed: $isReversed, '
        'originalFilePath: $originalFilePath)';
  }
}