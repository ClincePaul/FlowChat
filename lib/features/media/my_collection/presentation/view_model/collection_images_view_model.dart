import 'package:flutter/foundation.dart';
import 'package:flowchat/core/storage/app_storage_service.dart';
import 'package:flowchat/core/storage/app_storage_type.dart';
import 'package:flowchat/core/storage/collection_item.dart';
import 'mixins/collection_selection_mixin.dart';

class CollectionImagesViewModel extends ChangeNotifier
    with CollectionSelectionMixin {
  CollectionImagesViewModel({AppStorageService? storageService})
      : storageService = storageService ?? AppStorageService();

  final AppStorageService storageService;

  List<CollectionItem> images = [];
  bool isLoading = true;


  Future<void> loadImages({bool silent = false}) async {
  if (!silent) {
    isLoading = true;
    notifyListeners();
  }

  try {
    final items = await storageService.getCollectionItemsByType(
      AppStorageType.images,
    );
    items.sort((a, b) => b.savedAt.compareTo(a.savedAt));
    images = items;
  } catch (_) {
    images = [];
  }

  if (!silent) {
    isLoading = false;
  }

  notifyListeners();
}



  @override
  Future<void> deleteSelected() async {
  final itemsToDelete =
      images.where((img) => selectedIds.contains(img.id)).toList();

  for (final item in itemsToDelete) {
    await storageService.deleteCollectionItem(item);
  }

  selectedIds.clear();
  isSelectionMode = false;

  await loadImages(silent: true); // no skeleton flash, just swaps in the new list
}


  Future<void> deleteSingleItem(CollectionItem item) async {
    await storageService.deleteCollectionItem(item);

    final updatedList = List<CollectionItem>.from(images)
      ..removeWhere((img) => img.id == item.id);
    images = updatedList;

    notifyListeners();
  }
  /// Raw DateTime keys — "Today"/"Yesterday" formatting is a View concern.
  Map<DateTime, List<CollectionItem>> groupedByDay() {
    final Map<DateTime, List<CollectionItem>> groups = {};

    for (final image in images) {
      final day = DateTime(
        image.savedAt.year,
        image.savedAt.month,
        image.savedAt.day,
      );
      groups.putIfAbsent(day, () => []).add(image);
    }

    return groups;
  }
}