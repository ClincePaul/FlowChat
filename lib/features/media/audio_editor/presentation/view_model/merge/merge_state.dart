class MergeState {
  final Duration duration;
  final Duration start;
  final Duration end;
  final bool isProcessing;
  final bool isMerged;
  final bool isAudioPicked;
  final String originalFilePath;
  final String selectedAudioPath;
  final String selectedAudioName;

  const MergeState({
    this.duration = Duration.zero,
    this.start = Duration.zero,
    this.end = Duration.zero,
    this.isProcessing = false,
    this.isMerged = false,
    this.isAudioPicked = false,
    this.originalFilePath = '',
    this.selectedAudioPath = '',
    this.selectedAudioName = '',
  });

  MergeState copyWith({
    Duration? duration,
    Duration? start,
    Duration? end,
    bool? isProcessing,
    bool? isMerged,
    bool? isAudioPicked,
    String? originalFilePath,
    String? selectedAudioPath,
    String? selectedAudioName,
  }) {
    return MergeState(
      duration: duration ?? this.duration,
      start: start ?? this.start,
      end: end ?? this.end,
      isProcessing: isProcessing ?? this.isProcessing,
      isMerged: isMerged ?? this.isMerged,
      isAudioPicked: isAudioPicked ?? this.isAudioPicked,
      originalFilePath: originalFilePath ?? this.originalFilePath,
      selectedAudioPath: selectedAudioPath ?? this.selectedAudioPath,
      selectedAudioName: selectedAudioName ?? this.selectedAudioName,
    );
  }

  bool get hasAudio => selectedAudioPath.isNotEmpty;

  bool get hasValidRange => start < end;

  @override
  String toString() {
    return 'MergeState('
        'duration: $duration, '
        'start: $start, '
        'end: $end, '
        'isProcessing: $isProcessing, '
        'isMerged: $isMerged, '
        'isAudioPicked: $isAudioPicked, '
        'originalFilePath: $originalFilePath, '
        'selectedAudioPath: $selectedAudioPath, '
        'selectedAudioName: $selectedAudioName)';
  }
}