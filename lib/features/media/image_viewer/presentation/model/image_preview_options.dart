class ImagePreviewOptions {
  final bool showInfo;
  final bool showShare;
  final bool showCopy;
  final bool showViewInGallery;
  final bool showSetAsWallpaper;
  final bool showSetAsProfilePicture;
  final bool showSaveToCollection;
  final bool showExtractContents;
  final bool showSearchInWeb;
  final bool showDelete;
  final bool showReport;

  const ImagePreviewOptions({
    this.showInfo = true,
    this.showShare = true,
    this.showCopy = true,
    this.showViewInGallery = true,
    this.showSetAsWallpaper = true,
    this.showSetAsProfilePicture = true,
    this.showSaveToCollection = true,
    this.showExtractContents = true,
    this.showSearchInWeb = true,
    this.showDelete = true,
    this.showReport = true,
  });
}