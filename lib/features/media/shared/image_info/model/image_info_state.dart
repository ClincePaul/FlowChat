class ImageDimensions {
  final int width;
  final int height;

  const ImageDimensions({
    required this.width,
    required this.height,
  });
}


class ImageInfoData {
  final String fileName;
  final String fileType;
  final String extension;
  final String mimeType;

  final String fileSize;
  final int fileSizeBytes;

  final int width;
  final int height;

  final String aspectRatio;
  final String aspectRatioName;

  final String orientation;
  final String orientationDescription;

  final String megapixels;
  final String totalPixels;
  final String resolutionDescription;

  final String modifiedDate;
  final String lastAccessedDate;

  const ImageInfoData({
    required this.fileName,
    required this.fileType,
    required this.extension,
    required this.mimeType,
    required this.fileSize,
    required this.fileSizeBytes,
    required this.width,
    required this.height,
    required this.aspectRatio,
    required this.aspectRatioName,
    required this.orientation,
    required this.orientationDescription,
    required this.megapixels,
    required this.totalPixels,
    required this.resolutionDescription,
    required this.modifiedDate,
    required this.lastAccessedDate,
  });
}