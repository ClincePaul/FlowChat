import 'app_storage_type.dart';

class AppStorageLimitException implements Exception {
  final AppStorageType type;

  const AppStorageLimitException({
    required this.type,
  });

  String get message {
    switch (type) {
      case AppStorageType.images:
        return 'image_storage_limit_reached';

      case AppStorageType.videos:
        return 'video_storage_limit_reached';

      case AppStorageType.documents:
        return 'document_storage_limit_reached';

      case AppStorageType.audio:
        return 'audio_storage_limit_reached';
    }
  }

  @override
  String toString() => message;
}