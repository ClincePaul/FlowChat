class MuteState {
  final Duration duration;
  final Duration start;
  final Duration end;
  final bool isProcessing;
  final bool isMuted;
  final String originalFilePath;

  const MuteState({
    this.duration = Duration.zero,
    this.start = Duration.zero,
    this.end = Duration.zero,
    this.isProcessing = false,
    this.isMuted = false,
    this.originalFilePath = '',
  });

  MuteState copyWith({
    Duration? duration,
    Duration? start,
    Duration? end,
    bool? isProcessing,
    bool? isMuted,
    String? originalFilePath,
  }) {
    return MuteState(
      duration: duration ?? this.duration,
      start: start ?? this.start,
      end: end ?? this.end,
      isProcessing: isProcessing ?? this.isProcessing,
      isMuted: isMuted ?? this.isMuted,
      originalFilePath: originalFilePath ?? this.originalFilePath,
    );
  }

  Duration get muteDuration => end - start;

  bool get hasValidRange => start < end;

  @override
  String toString() {
    return 'MuteState('
        'duration: $duration, '
        'start: $start, '
        'end: $end, '
        'isProcessing: $isProcessing, '
        'isMuted: $isMuted, '
        'originalFilePath: $originalFilePath)';
  }
}