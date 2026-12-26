class VolumeState {
  final Duration duration;
  final Duration start;
  final Duration end;

  final bool isProcessing;

  final double volume;
  final double leftVolume;
  final double rightVolume;
  final double balance;
  final double stereoWidth;

  final double compressor;
  final double bass;
  final double treble;

  final bool isNormalized;

  final String originalFilePath;
  final bool isVolumeChanged;

  const VolumeState({
    this.duration = Duration.zero,
    this.start = Duration.zero,
    this.end = Duration.zero,
    this.isProcessing = false,
    this.volume = 0.75,
    this.leftVolume = 1.0,
    this.rightVolume = 1.0,
    this.balance = 0.5,
    this.stereoWidth = 1.0,
    this.compressor = 0.0,
    this.bass = 0.5,
    this.treble = 0.5,
    this.isNormalized = false,
    this.originalFilePath = '',
    this.isVolumeChanged = false,
  });

  VolumeState copyWith({
    Duration? duration,
    Duration? start,
    Duration? end,
    bool? isProcessing,
    double? volume,
    double? leftVolume,
    double? rightVolume,
    double? balance,
    double? stereoWidth,
    double? compressor,
    double? bass,
    double? treble,
    bool? isNormalized,
    bool? isVolumeChanged,
    String? originalFilePath,
  }) {
    return VolumeState(
      duration: duration ?? this.duration,
      start: start ?? this.start,
      end: end ?? this.end,
      isProcessing: isProcessing ?? this.isProcessing,
      volume: volume ?? this.volume,
      leftVolume: leftVolume ?? this.leftVolume,
      rightVolume: rightVolume ?? this.rightVolume,
      balance: balance ?? this.balance,
      stereoWidth: stereoWidth ?? this.stereoWidth,
      compressor: compressor ?? this.compressor,
      bass: bass ?? this.bass,
      treble: treble ?? this.treble,
      isNormalized: isNormalized ?? this.isNormalized,
      isVolumeChanged: isVolumeChanged ?? this.isVolumeChanged,
      originalFilePath: originalFilePath ?? this.originalFilePath,
    );
  }

  Duration get selectedDuration => end - start;

  bool get hasValidRange => start < end;

  bool get hasChanges {
    return volume != 0.75 ||
        leftVolume != 1.0 ||
        rightVolume != 1.0 ||
        balance != 0.5 ||
        stereoWidth != 1.0 ||
        compressor != 0.0 ||
        bass != 0.5 ||
        treble != 0.5 ||
        isNormalized;
  }

  @override
  String toString() {
    return 'VolumeState('
        'duration: $duration, '
        'start: $start, '
        'end: $end, '
        'isProcessing: $isProcessing, '
        'volume: $volume, '
        'leftVolume: $leftVolume, '
        'rightVolume: $rightVolume, '
        'balance: $balance, '
        'stereoWidth: $stereoWidth, '
        'compressor: $compressor, '
        'bass: $bass, '
        'treble: $treble, '
        'isNormalized: $isNormalized, '
        'isVolumeChanged: $isVolumeChanged, '
        'originalFilePath: $originalFilePath)';
  }
}
