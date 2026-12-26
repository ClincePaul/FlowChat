class MediaInfoState {
  final bool isLoading;
  final bool hasError;
  final bool isFileConverted;

  final String fileName;
  final String filePath;

  final String mediaInfoDivOneTxt;
  final String mediaInfoDivTwoTxt;
  final String mediaInfoDivThreeTxt;

  final String originalTypeTxt;

  const MediaInfoState({
    this.isLoading = false,
    this.hasError = false,
    this.isFileConverted = false,
    this.fileName = '',
    this.filePath = '',
    this.mediaInfoDivOneTxt = '',
    this.mediaInfoDivTwoTxt = '',
    this.mediaInfoDivThreeTxt = '',
    this.originalTypeTxt = '',
  });

  MediaInfoState copyWith({
    bool? isLoading,
    bool? hasError,
    bool? isFileConverted,
    String? fileName,
    String? filePath,
    String? mediaInfoDivOneTxt,
    String? mediaInfoDivTwoTxt,
    String? mediaInfoDivThreeTxt,
    String? originalTypeTxt,
  }) {
    return MediaInfoState(
      isLoading: isLoading ?? this.isLoading,
      hasError: hasError ?? this.hasError,
      isFileConverted: isFileConverted ?? this.isFileConverted,
      fileName: fileName ?? this.fileName,
      filePath: filePath ?? this.filePath,
      mediaInfoDivOneTxt: mediaInfoDivOneTxt ?? this.mediaInfoDivOneTxt,
      mediaInfoDivTwoTxt: mediaInfoDivTwoTxt ?? this.mediaInfoDivTwoTxt,
      mediaInfoDivThreeTxt: mediaInfoDivThreeTxt ?? this.mediaInfoDivThreeTxt,
      originalTypeTxt: originalTypeTxt ?? this.originalTypeTxt,
    );
  }
}
