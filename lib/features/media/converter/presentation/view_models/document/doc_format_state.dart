class DocumentFormatState {
  final String? selectedFormatId;
  final bool isConverting;
  final double progress;
  final String? errorMessage;
  final String? convertedFilePath;

  const DocumentFormatState({
    this.selectedFormatId,
    this.isConverting = false,
    this.progress = 0,
    this.errorMessage,
    this.convertedFilePath,
  });

  DocumentFormatState copyWith({
    String? selectedFormatId,
    bool? isConverting,
    double? progress,
    String? errorMessage,
    String? convertedFilePath,
    bool clearError = false,
    bool clearConvertedFilePath = false,
  }) {
    return DocumentFormatState(
      selectedFormatId: selectedFormatId ?? this.selectedFormatId,
      isConverting: isConverting ?? this.isConverting,
      progress: progress ?? this.progress,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      convertedFilePath: clearConvertedFilePath
          ? null
          : convertedFilePath ?? this.convertedFilePath,
    );
  }
}