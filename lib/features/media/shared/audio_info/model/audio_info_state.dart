class AudioInfoData {
  final String fileName;
  final String fileType;
  final String extension;
  final String mimeType;
  final String fileSize;
  final int fileSizeBytes;
  final String duration;
  final String modifiedDate;
  final String lastAccessedDate;

  const AudioInfoData({
    required this.fileName,
    required this.fileType,
    required this.extension,
    required this.mimeType,
    required this.fileSize,
    required this.fileSizeBytes,
    required this.duration,
    required this.modifiedDate,
    required this.lastAccessedDate,
  });
}