class TrimState {
  final Duration duration;
  final Duration originalDuration;
  final Duration start;
  final Duration end;
  final bool isProcessing;
  final bool isTrimmed;
  final String originalFilePath;
  final String trimmedFilePath;

  const TrimState({
    this.duration = Duration.zero,
    this.originalDuration = Duration.zero,
    this.start = Duration.zero,
    this.end = Duration.zero,
    this.isProcessing = false,
    this.isTrimmed = false,
    this.originalFilePath = '',
    this.trimmedFilePath = '',
  });

  TrimState copyWith({
    Duration? duration,
    Duration? originalDuration,
    Duration? start,
    Duration? end,
    bool? isProcessing,
    bool? isTrimmed,
    String? originalFilePath,
    String? trimmedFilePath,
  }) {
    return TrimState(
      duration: duration ?? this.duration,
      originalDuration: originalDuration ?? this.originalDuration,
      start: start ?? this.start,
      end: end ?? this.end,
      isProcessing: isProcessing ?? this.isProcessing,
      isTrimmed: isTrimmed ?? this.isTrimmed,
      originalFilePath: originalFilePath ?? this.originalFilePath,
      trimmedFilePath: trimmedFilePath ?? this.trimmedFilePath,
    );
  }

  Duration get trimmedDuration {
    if (end <= start) {
      return Duration.zero;
    }

    return end - start;
  }

  bool get hasValidRange => start < end;

  /// True only when the user actually moved a handle away from the full
  /// range. If start is still 0 and end is still the full duration,
  /// there's nothing to trim — the UI should disable Apply in that case
  /// rather than silently doing nothing on tap.
  bool get hasRangeChanged =>
      start > Duration.zero || end < duration;

  bool get canTrim =>
      !isProcessing && !isTrimmed && hasValidRange && hasRangeChanged;

  @override
  String toString() {
    return 'TrimState('
        'duration: $duration, '
        'originalDuration: $originalDuration, '
        'start: $start, '
        'end: $end, '
        'isProcessing: $isProcessing, '
        'isTrimmed: $isTrimmed, '
        'originalFilePath: $originalFilePath, '
        'trimmedFilePath: $trimmedFilePath)';
  }
}