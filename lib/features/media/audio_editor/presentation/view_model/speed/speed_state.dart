class SpeedState {
  final Duration duration;
  final Duration start;
  final Duration end;
  final double speed;
  final bool isProcessing;
  final bool isSpeedChanged;

  const SpeedState({
    this.duration = Duration.zero,
    this.start = Duration.zero,
    this.end = Duration.zero,
    this.speed = 1.0,
    this.isProcessing = false,
    this.isSpeedChanged = false,
  });

  bool get hasValidRange {
    return duration > Duration.zero &&
        start >= Duration.zero &&
        end <= duration &&
        start < end;
  }

  SpeedState copyWith({
    Duration? duration,
    Duration? start,
    Duration? end,
    double? speed,
    bool? isProcessing,
    bool? isSpeedChanged,
  }) {
    return SpeedState(
      duration: duration ?? this.duration,
      start: start ?? this.start,
      end: end ?? this.end,
      speed: speed ?? this.speed,
      isProcessing: isProcessing ?? this.isProcessing,
      isSpeedChanged: isSpeedChanged ?? this.isSpeedChanged,
    );
  }

  @override
  String toString() {
    return 'SpeedState('
        'duration: $duration, '
        'start: $start, '
        'end: $end, '
        'speed: $speed, '
        'isProcessing: $isProcessing, '
        'isSpeedChanged: $isSpeedChanged)';
  }
}