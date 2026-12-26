class StorageSizeUtils {
  static String formatBytes(
    int bytes, {
    int decimals = 2,
  }) {
    if (bytes <= 0) {
      return '0 B';
    }

    const units = [
      'B',
      'KB',
      'MB',
      'GB',
      'TB',
    ];

    final index =
        (bytes.bitLength - 1) ~/ 10;

    final safeIndex =
        index.clamp(0, units.length - 1);

    final size =
        bytes / (1 << (safeIndex * 10));

    if (safeIndex == 0) {
      return '${size.toInt()} ${units[safeIndex]}';
    }

    return '${size.toStringAsFixed(decimals)} ${units[safeIndex]}';
  }
}