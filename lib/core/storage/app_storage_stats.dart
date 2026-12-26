class AppStorageStats {
  final int imagesSize;
  final int videosSize;
  final int documentsSize;
  final int audioSize;

  final int imagesCount;
  final int videosCount;
  final int documentsCount;
  final int audioCount;

  const AppStorageStats({
    required this.imagesSize,
    required this.videosSize,
    required this.documentsSize,
    required this.audioSize,
    required this.imagesCount,
    required this.videosCount,
    required this.documentsCount,
    required this.audioCount,
  });

  int get totalSize =>
      imagesSize +
      videosSize +
      documentsSize +
      audioSize;

  int get totalCount =>
      imagesCount +
      videosCount +
      documentsCount +
      audioCount;
}