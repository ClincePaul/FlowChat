import 'app_storage_type.dart';

class AppStorageLimits {
  static const int oneGb = 1024 * 1024 * 1024;
  static const int twoGb = 2 * 1024 * 1024 * 1024;
  static const Map<AppStorageType, int> limits = {
    AppStorageType.images: oneGb,
    AppStorageType.videos: twoGb,
    AppStorageType.documents: oneGb,
    AppStorageType.audio: oneGb,
  };
  static int getLimit(
    AppStorageType type,
  ) {
    return limits[type] ?? 0;
  }
}
