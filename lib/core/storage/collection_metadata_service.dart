import 'dart:convert';
import 'dart:io';
import 'package:path/path.dart' as path;
import 'app_storage_paths.dart';
import 'collection_item.dart';

class CollectionMetadataService {
  final AppStoragePaths _storagePaths;

  CollectionMetadataService({
    AppStoragePaths? storagePaths,
  }) : _storagePaths =
            storagePaths ?? AppStoragePaths();

  Future<File> _getMetadataFile() async {
    final collectionDirectory =
        await _storagePaths.getCollectionDirectory();

    final metadataFile = File(
      path.join(
        collectionDirectory.path,
        'collection_metadata.json',
      ),
    );

    if (!await metadataFile.exists()) {
      await metadataFile.create(
        recursive: true,
      );

      await metadataFile.writeAsString(
        '[]',
        flush: true,
      );
    }

    return metadataFile;
  }

  Future<List<CollectionItem>> getItems() async {
    final metadataFile =
        await _getMetadataFile();

    final content =
        await metadataFile.readAsString();

    if (content.trim().isEmpty) {
      return [];
    }

    final decoded =
        jsonDecode(content) as List<dynamic>;

    return decoded
        .map(
          (item) => CollectionItem.fromJson(
            item as Map<String, dynamic>,
          ),
        )
        .toList();
  }

  Future<void> addItem(
    CollectionItem item,
  ) async {
    final items = await getItems();

    items.add(item);

    await _saveItems(items);
  }

  Future<void> removeItem(
    String id,
  ) async {
    final items = await getItems();

    items.removeWhere(
      (item) => item.id == id,
    );

    await _saveItems(items);
  }

  Future<void> updateItem(
    CollectionItem updatedItem,
  ) async {
    final items = await getItems();

    final index = items.indexWhere(
      (item) => item.id == updatedItem.id,
    );

    if (index == -1) {
      return;
    }

    items[index] = updatedItem;

    await _saveItems(items);
  }

  Future<void> _saveItems(
    List<CollectionItem> items,
  ) async {
    final metadataFile =
        await _getMetadataFile();

    final jsonList = items
        .map(
          (item) => item.toJson(),
        )
        .toList();

    final jsonString =
        jsonEncode(jsonList);

    await metadataFile.writeAsString(
      jsonString,
      flush: true,
    );
  }
}