import 'dart:io';
import 'package:flowchat/core/storage/app_storage_exception.dart';
import 'package:flowchat/core/storage/app_storage_limits.dart';
import 'package:flowchat/core/storage/app_storage_stats.dart';
import 'package:flowchat/core/storage/collection_item.dart';
import 'package:flowchat/core/storage/collection_metadata_service.dart';
import 'package:path/path.dart' as path;
import 'package:uuid/uuid.dart';
import 'app_storage_paths.dart';
import 'app_storage_type.dart';

class AppStorageService {
   final AppStoragePaths _storagePaths;
  final CollectionMetadataService _metadataService;

  AppStorageService({
    AppStoragePaths? storagePaths,
    CollectionMetadataService? metadataService,
  })  : _storagePaths =
            storagePaths ?? AppStoragePaths(),
        _metadataService =
            metadataService ??
                CollectionMetadataService();

  Future<void> initialize() async {
    await _storagePaths.initialize();
  }

Future<CollectionItem> replaceCollectionItemFile({
  required CollectionItem item,
  required File newFile,
}) async {
  // Overwrite the file in place so id/filePath stay identical —
  // the grid tile keeps its position, no reshuffle needed.
  if (newFile.path != item.filePath) {
    await newFile.copy(item.filePath);
  }

  final newSize = await File(item.filePath).length();

  final updatedItem = CollectionItem(
    id: item.id,
    filePath: item.filePath,
    fileName: item.fileName,
    type: item.type,
    size: newSize,
    savedAt: item.savedAt, // keep original date so it doesn't jump groups
  );

  await _metadataService.removeItem(item.id);
  await _metadataService.addItem(updatedItem);

  return updatedItem;
}

Future<File> saveFile({
  required File sourceFile,
  required AppStorageType type,
  required String fileName,
}) async {
  final directory =
      await _storagePaths.getStorageDirectory(type);

  final currentStorageSize =
      await getStorageSize(type);

  final newFileSize =
      await sourceFile.length();

  final storageLimit =
      AppStorageLimits.getLimit(type);

  final newTotalSize =
      currentStorageSize + newFileSize;


  if (newTotalSize > storageLimit) {
    throw AppStorageLimitException(
      type: type,
    );
  }

  const uuid = Uuid();

  final itemId = uuid.v4();

  final extension =
      path.extension(fileName);

  final uniqueFileName =
      '$itemId$extension';

  final destinationPath = path.join(
    directory.path,
    uniqueFileName,
  );

  final savedFile =
      await sourceFile.copy(
    destinationPath,
  );

  final collectionItem = CollectionItem(
    id: itemId,
    filePath: savedFile.path,
    fileName: fileName,
    type: type,
    size: newFileSize,
    savedAt: DateTime.now(),
  );

  await _metadataService.addItem(
    collectionItem,
  );

  return savedFile;
}
 
Future<File> saveBytes({
    required List<int> bytes,
    required AppStorageType type,
    required String fileName,
  }) async {
    final directory = await _storagePaths.getStorageDirectory(type);

    final destinationPath = path.join(
      directory.path,
      fileName,
    );

    final file = File(destinationPath);

    return file.writeAsBytes(
      bytes,
      flush: true,
    );
  }

Future<List<CollectionItem>> getCollectionItemsByType(
  AppStorageType type,
) async {
  final items = await _metadataService.getItems();

  return items
      .where((item) => item.type == type)
      .toList();
}

Future<void> deleteCollectionItem(
  CollectionItem item,
) async {
  final file = File(item.filePath);

  if (await file.exists()) {
    await file.delete();
  }

  await _metadataService.removeItem(
    item.id,
  );
}

 Future<bool> fileExists(
    String filePath,
  ) async {
    return File(filePath).exists();
  }

  Future<int> getFileSize(
    String filePath,
  ) async {
    final file = File(filePath);

    if (!await file.exists()) {
      return 0;
    }

    return file.length();
  }

  Future<int> getStorageSize(
    AppStorageType type,
  ) async {
    final directory = await _storagePaths.getStorageDirectory(type);

    if (!await directory.exists()) {
      return 0;
    }

    var totalSize = 0;

    await for (final entity in directory.list(
      recursive: true,
      followLinks: false,
    )) {
      if (entity is File) {
        totalSize += await entity.length();
      }
    }

    return totalSize;
  }

  Future<int> getTotalStorageSize() async {
    var totalSize = 0;

    for (final type in AppStorageType.values) {
      totalSize += await getStorageSize(type);
    }

    return totalSize;
  }

  Future<void> deleteFile(
    String filePath,
  ) async {
    final file = File(filePath);

    if (await file.exists()) {
      await file.delete();
    }
  }

  Future<void> deleteStorage(
  AppStorageType type,
) async {
  final items = await getCollectionItemsByType(type);
  for (final item in items) {
    await deleteCollectionItem(item);
  }
}

  Future<List<File>> getFiles(
    AppStorageType type,
  ) async {
    final directory = await _storagePaths.getStorageDirectory(type);

    if (!await directory.exists()) {
      return [];
    }

    final files = <File>[];

    await for (final entity in directory.list(
      recursive: true,
      followLinks: false,
    )) {
      if (entity is File) {
        files.add(entity);
      }
    }

    return files;
  }

  Future<Directory> getStorageDirectory(
    AppStorageType type,
  ) async {
    return _storagePaths.getStorageDirectory(type);
  }

  /// Returns the root Collection directory.
  Future<Directory> getCollectionDirectory() async {
    return _storagePaths.getCollectionDirectory();
  }

// Future<AppStorageStats> getStorageStats() async {
//   final images = await getCollectionItemsByType(AppStorageType.images);
//   final videos = await getCollectionItemsByType(AppStorageType.videos);
//   final documents = await getCollectionItemsByType(AppStorageType.documents);
//   final audio = await getCollectionItemsByType(AppStorageType.audio);

//   int sumSize(List<CollectionItem> items) =>
//       items.fold(0, (total, item) => total + item.size);

//   return AppStorageStats(
//     imagesSize: sumSize(images),
//     videosSize: sumSize(videos),
//     documentsSize: sumSize(documents),
//     audioSize: sumSize(audio),
//     imagesCount: images.length,
//     videosCount: videos.length,
//     documentsCount: documents.length,
//     audioCount: audio.length,
//   );
// }

Future<AppStorageStats> getStorageStats() async {
  Future<(int, int)> getStats(AppStorageType type) async {
    final files = await getFiles(type);

    var totalSize = 0;

    for (final file in files) {
      totalSize += await file.length();
    }

    return (totalSize, files.length);
  }

  final images = await getStats(AppStorageType.images);
  final videos = await getStats(AppStorageType.videos);
  final documents = await getStats(AppStorageType.documents);
  final audio = await getStats(AppStorageType.audio);

  return AppStorageStats(
    imagesSize: images.$1,
    imagesCount: images.$2,
    videosSize: videos.$1,
    videosCount: videos.$2,
    documentsSize: documents.$1,
    documentsCount: documents.$2,
    audioSize: audio.$1,
    audioCount: audio.$2,
  );
}

}