class FadeInState {
  final Duration duration;
  final Duration start;
  final Duration end;
  final bool isProcessing;
  final bool isFaded;
  final String originalFilePath;

  const FadeInState({
    this.duration = Duration.zero,
    this.start = Duration.zero,
    this.end = Duration.zero,
    this.isProcessing = false,
    this.isFaded = false,
    this.originalFilePath = '',
  });

  FadeInState copyWith({
    Duration? duration,
    Duration? start,
    Duration? end,
    bool? isProcessing,
    bool? isFaded,
    String? originalFilePath,
  }) {
    return FadeInState(
      duration: duration ?? this.duration,
      start: start ?? this.start,
      end: end ?? this.end,
      isProcessing: isProcessing ?? this.isProcessing,
      isFaded: isFaded ?? this.isFaded,
      originalFilePath: originalFilePath ?? this.originalFilePath,
    );
  }

  Duration get fadeDuration {
    if (end <= start) {
      return Duration.zero;
    }

    return end - start;
  }

  bool get hasValidRange => start < end;

  @override
  String toString() {
    return 'FadeInState('
        'duration: $duration, '
        'start: $start, '
        'end: $end, '
        'isProcessing: $isProcessing, '
        'isFaded: $isFaded, '
        'originalFilePath: $originalFilePath)';
  }
}
