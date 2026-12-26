class MediaCompressorState {
  final bool isLoading;
  final bool hasError;

  final String fileName;
  final String filePath;
  
  final String mediainfotextone;
  final String mediaInfoDivOneTxt;
  final String mediaInfoDivTwoTxt;
  final String mediaInfoDiv3Txt;

  final String originalTypeTxt;

  const MediaCompressorState({
    this.isLoading = false,
    this.hasError = false,
    this.fileName = '',
    this.filePath = '',
    this.mediainfotextone ='',
    this.mediaInfoDivOneTxt = '',
    this.mediaInfoDivTwoTxt = '',
    this.mediaInfoDiv3Txt = '',
    this.originalTypeTxt = '',
  });
}

