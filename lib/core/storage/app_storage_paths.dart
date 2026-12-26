import 'dart:io';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

import 'app_storage_type.dart';

class AppStoragePaths {
  static const String _collectionFolder = 'collection';

  Future<Directory> get _appDirectory async {
    return getApplicationDocumentsDirectory();
  }

  /// Root Collection directory.
  ///
  /// Example:
  /// /.../collection/
  Future<Directory> getCollectionDirectory() async {
    final appDirectory = await _appDirectory;

    final collectionDirectory = Directory(
      path.join(
        appDirectory.path,
        _collectionFolder,
      ),
    );

    if (!await collectionDirectory.exists()) {
      await collectionDirectory.create(
        recursive: true,
      );
    }

    return collectionDirectory;
  }

  /// Returns the directory for a specific storage type.
  ///
  /// Example:
  /// /.../collection/images/
  /// /.../collection/videos/
  /// /.../collection/documents/
  /// /.../collection/audio/
  Future<Directory> getStorageDirectory(
    AppStorageType type,
  ) async {
    final collectionDirectory = await getCollectionDirectory();

    final storageDirectory = Directory(
      path.join(
        collectionDirectory.path,
        type.folderName,
      ),
    );

    if (!await storageDirectory.exists()) {
      await storageDirectory.create(
        recursive: true,
      );
    }

    return storageDirectory;
  }

  /// Creates the complete Collection storage structure.
  Future<void> initialize() async {
    await getCollectionDirectory();

    for (final type in AppStorageType.values) {
      await getStorageDirectory(type);
    }
  }
}